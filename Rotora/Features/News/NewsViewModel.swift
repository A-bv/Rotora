//
//  NewsViewModel.swift
//  Rotora
//
//  Created by Alexandre Bevilacqua on 26.08.2024.
//

import Foundation
import Observation

@Observable
final class NewsViewModel {
    var state: ContentState { loader.state }

    private let service: RotoraService
    private let language: ContentLanguage
    private let transformer = ContentTransformer()
    private let loader = ContentLoader()

    init(service: RotoraService, language: ContentLanguage = ContentLanguage(locale: .current)) {
        self.service = service
        self.language = language
    }

    func fetchNews() async {
        if state.isLoaded { return }

        await loader.load {
            transformer.transform(try await service.fetchNews(language: language))
        }
    }
}
