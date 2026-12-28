//
//  ContentModel.swift
//  Rotora
//
//  Created by Alexandre Bevilacqua on 12.08.2024.
//

struct ContentModel: Decodable, Equatable {
    let title: String
    let description: String?
    let imageURL: String?

    private enum CodingKeys: String, CodingKey {
        case title
        case description
        case imageURL = "image_url"
    }
}
