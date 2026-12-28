//
//  RecordedImageProtocol.swift
//  RotoraUITestHost
//
//  Created by Alexandre Bevilacqua on 27.12.2026.
//

import Foundation

nonisolated final class RecordedImageProtocol: URLProtocol {
    private enum Constants {
        static let fileExtension = "jpg"
        static let mimeType = "image/jpeg"
    }

    override class func canInit(with request: URLRequest) -> Bool {
        request.url?.pathExtension == Constants.fileExtension
    }

    override class func canonicalRequest(for request: URLRequest) -> URLRequest {
        request
    }

    override func startLoading() {
        guard let url = request.url,
              let file = Bundle.main.url(forResource: url.deletingPathExtension().lastPathComponent, withExtension: Constants.fileExtension),
              let data = try? Data(contentsOf: file) else {
            client?.urlProtocol(self, didFailWithError: URLError(.fileDoesNotExist))
            return
        }
        let response = URLResponse(url: url, mimeType: Constants.mimeType, expectedContentLength: data.count, textEncodingName: nil)
        client?.urlProtocol(self, didReceive: response, cacheStoragePolicy: .notAllowed)
        client?.urlProtocol(self, didLoad: data)
        client?.urlProtocolDidFinishLoading(self)
    }

    override func stopLoading() {}
}
