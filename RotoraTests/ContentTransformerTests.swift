//
//  ContentTransformerTests.swift
//  RotoraTests
//
//  Created by Alexandre Bevilacqua on 04.12.2026.
//

import Foundation
import Testing
@testable import RotoraUITestHost

@MainActor
struct ContentTransformerTests {
    private let transformer = ContentTransformer()

    @Test func transform_keepsTitleSummaryAndImageURL() {
        let model = ContentModel(title: "Nice ↔ Monaco", description: "Fly in 7 minutes.", imageURL: "https://example.com/a.jpg")

        let item = transformer.transform([model]).first

        #expect(item == ContentItemModel(id: 0, title: "Nice ↔ Monaco", summary: "Fly in 7 minutes.", imageURL: URL(string: "https://example.com/a.jpg")))
    }

    @Test func transform_dropsAnEmptySummary() {
        let models = [
            ContentModel(title: "Montauk Sky", description: nil, imageURL: nil),
            ContentModel(title: "Events", description: "  \n ", imageURL: nil)
        ]

        let items = transformer.transform(models)

        #expect(items.map(\.summary) == [nil, nil])
        #expect(items.map(\.imageURL) == [nil, nil])
    }

    @Test func transform_givesItemsWithTheSameTitleDifferentIDs() {
        let models = [
            ContentModel(title: "Events", description: "Summer", imageURL: nil),
            ContentModel(title: "Events", description: "Winter", imageURL: nil)
        ]

        let items = transformer.transform(models)

        #expect(items.map(\.title) == ["Events", "Events"])
        #expect(Set(items.map(\.id)).count == 2)
    }

    @Test func decoding_acceptsAMissingDescriptionAndImage() throws {
        let json = Data(#"{"services": [{"title": "Montauk Sky"}]}"#.utf8)

        let response = try JSONDecoder().decode(ServiceResponse.self, from: json)

        #expect(response.services == [ContentModel(title: "Montauk Sky", description: nil, imageURL: nil)])
    }
}
