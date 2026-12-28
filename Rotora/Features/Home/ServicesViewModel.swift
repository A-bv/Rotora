//
//  ServicesViewModel.swift
//  Rotora
//
//  Created by Alexandre Bevilacqua on 12.08.2024.
//

import Foundation
import Observation

@Observable
final class ServicesViewModel {
    var state: ContentState { loader.state }
    var selectedRegion: ServiceRegion = .usa

    private let service: RotoraService
    private let language: ContentLanguage
    private let transformer = ContentTransformer()
    private let loader = ContentLoader()
    private var requestedRegion: ServiceRegion?

    init(service: RotoraService, language: ContentLanguage = ContentLanguage(locale: .current)) {
        self.service = service
        self.language = language
    }

    func fetchServices() async {
        let region = selectedRegion
        if state.isLoaded, region == requestedRegion { return }

        requestedRegion = region
        await loader.load {
            transformer.transform(try await service.fetchServices(region: region, language: language))
        }
    }
}
