//
//  ContentItemModel.swift
//  Rotora
//
//  Created by Alexandre Bevilacqua on 04.12.2026.
//

import Foundation

struct ContentItemModel: Identifiable, Equatable {
    let id: Int
    let title: String
    let summary: String?
    let imageURL: URL?
}
