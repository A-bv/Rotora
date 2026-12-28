//
//  FakeDataSession.swift
//  RotoraTests
//
//  Created by Alexandre Bevilacqua on 04.12.2026.
//

import Foundation
@testable import RotoraUITestHost

@MainActor
final class FakeDataSession: DataSession {
    private let statusCode: Int
    private let body: Data
    private(set) var requestedURLs: [URL] = []

    init(statusCode: Int = 200, body: String) {
        self.statusCode = statusCode
        self.body = Data(body.utf8)
    }

    func data(for request: URLRequest) async throws -> (Data, URLResponse) {
        guard let url = request.url,
              let response = HTTPURLResponse(url: url, statusCode: statusCode, httpVersion: nil, headerFields: nil) else {
            throw URLError(.badURL)
        }
        requestedURLs.append(url)
        return (body, response)
    }
}
