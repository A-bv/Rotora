//
//  RotoraServiceImplTests.swift
//  RotoraTests
//
//  Created by Alexandre Bevilacqua on 04.12.2026.
//

import Foundation
import Testing
@testable import RotoraUITestHost

@MainActor
struct RotoraServiceImplTests {
    private let servicesJSON = #"{"services": [{"title": "Rotora Airport", "description": "Fly to the airport.", "image_url": "https://example.com/a.jpg"}]}"#
    private let newsJSON = #"{"articles": [{"title": "New route"}]}"#

    @Test(arguments: [
        (ServiceRegion.usa, ContentLanguage.english, "home-services-usa-en.json"),
        (.usa, .french, "home-services-usa-fr.json"),
        (.europe, .english, "home-services-europe-en.json"),
        (.europe, .french, "home-services-europe-fr.json"),
        (.canada, .english, "home-services-canada-en.json"),
        (.canada, .french, "home-services-canada-fr.json")
    ])
    func fetchServices_requestsTheFileForRegionAndLanguage(region: ServiceRegion, language: ContentLanguage, file: String) async throws {
        let session = FakeDataSession(body: servicesJSON)
        let sut = RotoraServiceImpl(session: session)

        let services = try await sut.fetchServices(region: region, language: language)

        #expect(session.requestedURLs.last?.lastPathComponent == file)
        #expect(services == [ContentModel(title: "Rotora Airport", description: "Fly to the airport.", imageURL: "https://example.com/a.jpg")])
    }

    @Test(arguments: [(ContentLanguage.english, "news-en.json"), (.french, "news-fr.json")])
    func fetchNews_requestsTheFileForLanguage(language: ContentLanguage, file: String) async throws {
        let session = FakeDataSession(body: newsJSON)
        let sut = RotoraServiceImpl(session: session)

        let articles = try await sut.fetchNews(language: language)

        #expect(session.requestedURLs.last?.lastPathComponent == file)
        #expect(articles == [ContentModel(title: "New route", description: nil, imageURL: nil)])
    }

    @Test func fetchNews_whenTheServerFails_throwsInvalidResponse() async {
        let sut = RotoraServiceImpl(session: FakeDataSession(statusCode: 404, body: "Not Found"))

        await #expect(throws: RotoraServiceError.invalidResponse) {
            try await sut.fetchNews(language: .english)
        }
    }

    @Test func fetchServices_whenTheJSONIsInvalid_throwsDecodingError() async {
        let sut = RotoraServiceImpl(session: FakeDataSession(body: "{}"))

        await #expect(throws: RotoraServiceError.decodingError) {
            try await sut.fetchServices(region: .usa, language: .english)
        }
    }

    @Test(arguments: [("fr_CA", ContentLanguage.french), ("en_US", .english), ("de_DE", .english)])
    func contentLanguage_followsTheLocale(identifier: String, language: ContentLanguage) {
        #expect(ContentLanguage(locale: Locale(identifier: identifier)) == language)
    }
}
