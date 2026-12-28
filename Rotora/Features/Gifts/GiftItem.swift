//
//  GiftItem.swift
//  Rotora
//
//  Created by Alexandre Bevilacqua on 16.08.2024.
//

import Foundation

struct GiftItem: Identifiable {
    let id: String
    let icon: String
    let title: String
    let summary: String
    let price: Int

    var priceTag: String {
        price.formatted(.currency(code: "EUR").presentation(.narrow).precision(.fractionLength(0)))
    }

    static let all: [GiftItem] = [
        .init(
            id: "voucher",
            icon: "ticket",
            title: String(localized: "Flight voucher"),
            summary: String(localized: "Valid for one year on any flight."),
            price: 250
        ),
        .init(
            id: "cap",
            icon: "hat.cap",
            title: String(localized: "Pilot's cap"),
            summary: String(localized: "Navy cotton, one size."),
            price: 35
        ),
        .init(
            id: "print",
            icon: "photo.artframe",
            title: String(localized: "Coast print"),
            summary: String(localized: "The Riviera from the air, 50 × 70 cm."),
            price: 60
        )
    ]
}
