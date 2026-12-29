//
//  TripCard+DisplayText.swift
//  Rotora
//
//  Created by Alexandre Bevilacqua on 29.12.2026.
//

import Foundation

extension TripCard {
    var priceTag: String? {
        price.map { price in
            let formattedPrice = price.formatted(.currency(code: currency.code).presentation(.narrow).precision(.fractionLength(0)))
            return String(localized: "From \(formattedPrice)")
        }
    }

    var durationTag: String? {
        duration.map { Duration.seconds($0 * 60).formatted(.units(allowed: [.hours, .minutes], width: .wide)) }
    }

    var spokenSummary: String {
        [title, location, priceTag, durationTag].compactMap(\.self).formatted(.list(type: .and, width: .narrow))
    }
}
