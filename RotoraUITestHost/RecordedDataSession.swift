//
//  RecordedDataSession.swift
//  RotoraUITestHost
//
//  Created by Alexandre Bevilacqua on 04.12.2026.
//

import Foundation

struct RecordedDataSession: DataSession {
    private enum Constants {
        static let failureArgument = "-UITestNetworkFailure"
        static let successCode = 200
        static let failureCode = 500
    }

    func data(for request: URLRequest) async throws -> (Data, URLResponse) {
        guard let url = request.url else { throw URLError(.badURL) }
        if ProcessInfo.processInfo.arguments.contains(Constants.failureArgument) {
            return (Data(), response(for: url, code: Constants.failureCode))
        }
        guard let file = Bundle.main.url(forResource: url.deletingPathExtension().lastPathComponent, withExtension: "json") else {
            throw URLError(.fileDoesNotExist)
        }
        return (try Data(contentsOf: file), response(for: url, code: Constants.successCode))
    }

    private func response(for url: URL, code: Int) -> URLResponse {
        HTTPURLResponse(url: url, statusCode: code, httpVersion: nil, headerFields: nil) ?? URLResponse()
    }
}
