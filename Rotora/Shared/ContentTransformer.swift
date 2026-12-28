//
//  ContentTransformer.swift
//  Rotora
//
//  Created by Alexandre Bevilacqua on 04.12.2026.
//

import Foundation

struct ContentTransformer {
    func transform(_ models: [ContentModel]) -> [ContentItemModel] {
        models.enumerated().map { position, model in
            ContentItemModel(
                id: position,
                title: model.title,
                summary: cleanSummary(model.description),
                imageURL: model.imageURL.flatMap(URL.init(string:)))
        }
    }

    private func cleanSummary(_ description: String?) -> String? {
        guard let summary = description?.trimmingCharacters(in: .whitespacesAndNewlines), !summary.isEmpty else {
            return nil
        }
        return summary
    }
}
