//
//  NewsViewModelTests.swift
//  RotoraTests
//
//  Created by Alexandre Bevilacqua on 26.08.2024.
//

import Foundation
import Testing
@testable import RotoraUITestHost

@MainActor
struct NewsViewModelTests {
    private let content = [ContentModel(title: "New route", description: "Now flying to Nice.", imageURL: "https://example.com/n.jpg")]
    private let expectedItems = [ContentItemModel(id: 0, title: "New route", summary: "Now flying to Nice.", imageURL: URL(string: "https://example.com/n.jpg"))]

    @Test func viewModel_beforeLoading_isLoading() {
        let sut = NewsViewModel(service: MockRotoraService())

        #expect(sut.state == .loading)
    }

    @Test(arguments: [ContentLanguage.english, .french])
    func fetchNews_whenTheServiceSucceeds_isLoadedInTheLanguage(language: ContentLanguage) async {
        let service = MockRotoraService(content: content)
        let sut = NewsViewModel(service: service, language: language)

        await sut.fetchNews()

        #expect(sut.state == .loaded(expectedItems))
        #expect(service.requestedLanguages == [language])
    }

    @Test func fetchNews_whenTheServiceFails_isFailed() async {
        let sut = NewsViewModel(service: MockRotoraService(error: RotoraServiceError.invalidResponse))

        await sut.fetchNews()

        #expect(sut.state == .failed)
    }

    @Test(.timeLimit(.minutes(1)))
    func fetchNews_whenCancelled_isNotFailed() async {
        let service = PausedRotoraService()
        let sut = NewsViewModel(service: service)
        let load = Task { await sut.fetchNews() }
        await service.waitForRequests(1)

        load.cancel()
        service.answer(request: 0, with: .failure(URLError(.cancelled)))
        await load.value

        #expect(sut.state == .loading)
    }

    @Test(.timeLimit(.minutes(1)))
    func fetchNews_whenAnOlderRequestFailsLast_keepsTheArticles() async {
        let service = PausedRotoraService()
        let sut = NewsViewModel(service: service)
        let olderLoad = Task { await sut.fetchNews() }
        await service.waitForRequests(1)
        let newerLoad = Task { await sut.fetchNews() }
        await service.waitForRequests(2)

        service.answer(request: 1, with: .success(content))
        await newerLoad.value
        service.answer(request: 0, with: .failure(RotoraServiceError.invalidResponse))
        await olderLoad.value

        #expect(sut.state == .loaded(expectedItems))
    }

    @Test func fetchNews_whenAlreadyLoaded_sendsNoRequest() async {
        let service = MockRotoraService(content: content)
        let sut = NewsViewModel(service: service, language: .english)
        await sut.fetchNews()

        await sut.fetchNews()

        #expect(service.requestedLanguages == [.english])
        #expect(sut.state == .loaded(expectedItems))
    }

    @Test func fetchNews_afterAFailure_loadsAgain() async {
        let service = MockRotoraService(content: content, error: RotoraServiceError.invalidResponse)
        let sut = NewsViewModel(service: service)
        await sut.fetchNews()
        service.error = nil

        await sut.fetchNews()

        #expect(sut.state == .loaded(expectedItems))
    }
}
