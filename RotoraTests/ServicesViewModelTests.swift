//
//  ServicesViewModelTests.swift
//  RotoraTests
//
//  Created by Alexandre Bevilacqua on 12.08.2024.
//

import Foundation
import Testing
@testable import RotoraUITestHost

@MainActor
struct ServicesViewModelTests {
    private let content = [ContentModel(title: "Rotora Airport", description: " Fly to the airport. ", imageURL: "https://example.com/a.jpg")]
    private let expectedItems = [ContentItemModel(id: 0, title: "Rotora Airport", summary: "Fly to the airport.", imageURL: URL(string: "https://example.com/a.jpg"))]

    @Test func viewModel_beforeLoading_isLoading() {
        let sut = ServicesViewModel(service: MockRotoraService())

        #expect(sut.state == .loading)
    }

    @Test func fetchServices_whenTheServiceSucceeds_isLoadedWithTransformedItems() async {
        let sut = ServicesViewModel(service: MockRotoraService(content: content))

        await sut.fetchServices()

        #expect(sut.state == .loaded(expectedItems))
    }

    @Test func fetchServices_whenTheServiceFails_isFailed() async {
        let sut = ServicesViewModel(service: MockRotoraService(error: RotoraServiceError.invalidResponse))

        await sut.fetchServices()

        #expect(sut.state == .failed)
    }

    @Test(arguments: ServiceRegion.allCases)
    func fetchServices_requestsTheSelectedRegionInTheLanguage(region: ServiceRegion) async {
        let service = MockRotoraService(content: content)
        let sut = ServicesViewModel(service: service, language: .french)
        sut.selectedRegion = region

        await sut.fetchServices()

        #expect(service.requestedRegions == [region])
        #expect(service.requestedLanguages == [.french])
    }

    @Test(.timeLimit(.minutes(1)))
    func fetchServices_whenCancelled_isNotFailed() async {
        let service = PausedRotoraService()
        let sut = ServicesViewModel(service: service)
        let load = Task { await sut.fetchServices() }
        await service.waitForRequests(1)

        load.cancel()
        service.answer(request: 0, with: .failure(URLError(.cancelled)))
        await load.value

        #expect(sut.state == .loading)
    }

    @Test(.timeLimit(.minutes(1)), arguments: [
        Result<[ContentModel], Error>.success([ContentModel(title: "USA", description: nil, imageURL: nil)]),
        .failure(RotoraServiceError.invalidResponse)
    ])
    func fetchServices_whenAnOlderRequestEndsLast_keepsTheSelectedRegion(lateAnswer: Result<[ContentModel], Error>) async {
        let service = PausedRotoraService()
        let sut = ServicesViewModel(service: service)
        let olderLoad = Task { await sut.fetchServices() }
        await service.waitForRequests(1)
        sut.selectedRegion = .europe
        let newerLoad = Task { await sut.fetchServices() }
        await service.waitForRequests(2)

        service.answer(request: 1, with: .success(content))
        await newerLoad.value
        service.answer(request: 0, with: lateAnswer)
        await olderLoad.value

        #expect(sut.state == .loaded(expectedItems))
    }

    @Test func fetchServices_whenTheRegionIsAlreadyLoaded_sendsNoRequest() async {
        let service = MockRotoraService(content: content)
        let sut = ServicesViewModel(service: service)
        await sut.fetchServices()

        await sut.fetchServices()

        #expect(service.requestedRegions == [.usa])
        #expect(sut.state == .loaded(expectedItems))
    }

    @Test func fetchServices_afterARegionChange_loadsAgain() async {
        let service = MockRotoraService(content: content)
        let sut = ServicesViewModel(service: service)
        await sut.fetchServices()
        sut.selectedRegion = .europe

        await sut.fetchServices()

        #expect(service.requestedRegions == [.usa, .europe])
    }

    @Test func fetchServices_afterAFailure_loadsAgain() async {
        let service = MockRotoraService(content: content, error: RotoraServiceError.invalidResponse)
        let sut = ServicesViewModel(service: service)
        await sut.fetchServices()
        service.error = nil

        await sut.fetchServices()

        #expect(sut.state == .loaded(expectedItems))
    }
}
