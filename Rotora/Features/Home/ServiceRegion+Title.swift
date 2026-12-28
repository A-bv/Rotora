//
//  ServiceRegion+Title.swift
//  Rotora
//
//  Created by Alexandre Bevilacqua on 04.12.2026.
//

import Foundation

extension ServiceRegion {
    var title: String {
        switch self {
        case .usa: String(localized: "USA")
        case .europe: String(localized: "Europe")
        case .canada: String(localized: "Canada")
        }
    }
}
