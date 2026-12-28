//
//  PausedRotoraService.swift
//  RotoraTests
//
//  Created by Alexandre Bevilacqua on 24.12.2026.
//

import Foundation
@testable import RotoraUITestHost

@MainActor
final class PausedRotoraService: RotoraService {
    private var requests: [CheckedContinuation<[ContentModel], Error>] = []

    func fetchServices(region: ServiceRegion, language: ContentLanguage) async throws -> [ContentModel] {
        try await pause()
    }

    func fetchNews(language: ContentLanguage) async throws -> [ContentModel] {
        try await pause()
    }

    func waitForRequests(_ count: Int) async {
        while requests.count < count {
            await Task.yield()
        }
    }

    func answer(request index: Int, with result: Result<[ContentModel], Error>) {
        requests[index].resume(with: result)
    }

    private func pause() async throws -> [ContentModel] {
        try await withCheckedThrowingContinuation { requests.append($0) }
    }
}
