//
//  ContentLoader.swift
//  Rotora
//
//  Created by Alexandre Bevilacqua on 27.12.2026.
//

import Foundation
import Observation

@Observable
final class ContentLoader {
    private(set) var state: ContentState = .loading

    private var latestLoad: UUID?

    func load(_ fetchItems: () async throws -> [ContentItemModel]) async {
        let load = UUID()
        latestLoad = load
        state = .loading

        let result: ContentState
        do {
            result = .loaded(try await fetchItems())
        } catch {
            result = .failed
        }

        guard load == latestLoad, !Task.isCancelled else { return }
        state = result
    }
}
