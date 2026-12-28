//
//  RotoraService.swift
//  Rotora
//
//  Created by Alexandre Bevilacqua on 04.12.2026.
//

protocol RotoraService {
    func fetchServices(region: ServiceRegion, language: ContentLanguage) async throws -> [ContentModel]
    func fetchNews(language: ContentLanguage) async throws -> [ContentModel]
}
