//
//  RotoraServiceImpl.swift
//  Rotora
//
//  Created by Alexandre Bevilacqua on 04.12.2026.
//

import Foundation
import OSLog

final class RotoraServiceImpl: RotoraService {
    private enum Constants {
        static let successCode = 200
        static let baseURL = "https://gist.githubusercontent.com/A-bv/335d6a5b96df72d0251cf4a5f54efe3a/raw/"
        static let servicesFilePrefix = "home-services"
        static let newsFilePrefix = "news"
        static let fileExtension = ".json"
    }

    private let session: DataSession
    private let logger = Logger(subsystem: Bundle.main.bundleIdentifier ?? "Rotora", category: "RotoraService")

    init(session: DataSession = URLSession.shared) {
        self.session = session
    }

    func fetchServices(region: ServiceRegion, language: ContentLanguage) async throws -> [ContentModel] {
        let response: ServiceResponse = try await fetch(file: [Constants.servicesFilePrefix, region.rawValue, language.rawValue])
        return response.services
    }

    func fetchNews(language: ContentLanguage) async throws -> [ContentModel] {
        let response: NewsResponse = try await fetch(file: [Constants.newsFilePrefix, language.rawValue])
        return response.articles
    }

    private func fetch<Model: Decodable>(file nameParts: [String]) async throws -> Model {
        guard let url = URL(string: Constants.baseURL + nameParts.joined(separator: "-") + Constants.fileExtension) else {
            throw RotoraServiceError.invalidURL
        }

        let (data, response) = try await session.data(for: URLRequest(url: url))

        guard let response = response as? HTTPURLResponse, response.statusCode == Constants.successCode else {
            logger.error("Unexpected response for \(url, privacy: .public): \(response, privacy: .public)")
            throw RotoraServiceError.invalidResponse
        }

        do {
            return try JSONDecoder().decode(Model.self, from: data)
        } catch {
            logger.error("Unreadable JSON at \(url, privacy: .public): \(error, privacy: .public)")
            throw RotoraServiceError.decodingError
        }
    }
}
