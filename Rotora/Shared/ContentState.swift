//
//  ContentState.swift
//  Rotora
//
//  Created by Alexandre Bevilacqua on 04.12.2026.
//

import Foundation

enum ContentState: Equatable {
    case loading
    case loaded([ContentItemModel])
    case failed

    var isLoaded: Bool {
        if case .loaded = self { true } else { false }
    }
}
