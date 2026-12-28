//
//  MockRotoraService.swift
//  RotoraTests
//
//  Created by Alexandre Bevilacqua on 04.12.2026.
//

import Foundation
@testable import RotoraUITestHost

@MainActor
final class MockRotoraService: RotoraService {
    var content: [ContentModel]
    var error: Error?
    private(set) var requestedRegions: [ServiceRegion] = []
    private(set) var requestedLanguages: [ContentLanguage] = []

    init(content: [ContentModel] = [], error: Error? = nil) {
        self.content = content
        self.error = error
    }

    func fetchServices(region: ServiceRegion, language: ContentLanguage) async throws -> [ContentModel] {
        requestedRegions.append(region)
        requestedLanguages.append(language)
        return try result()
    }

    func fetchNews(language: ContentLanguage) async throws -> [ContentModel] {
        requestedLanguages.append(language)
        return try result()
    }

    private func result() throws -> [ContentModel] {
        if let error { throw error }
        return content
    }
}
