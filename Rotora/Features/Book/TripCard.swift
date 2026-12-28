//
//  TripCard.swift
//  Rotora
//
//  Created by Alexandre Bevilacqua on 19.09.2024.
//

import Foundation

struct TripCard: Identifiable, Hashable {
    enum Name: Hashable {
        case route(from: String, to: String)
        case tour(String)
    }

    enum ServiceType {
        case commute
        case sharedTour
        case privateTour
    }
    
    enum Region: CaseIterable {
        case europe
        case usa
        case worldwide
    }
    
    enum CardCurrency {
        case usDollar
        case euro

        var code: String {
            switch self {
            case .usDollar: "USD"
            case .euro: "EUR"
            }
        }
    }
    
    var id: UUID = .init()
    var name: Name
    var title: String {
        switch name {
        case .route(let departure, let arrival): "\(departure) - \(arrival)"
        case .tour(let title): title
        }
    }
    var shortTitle: String {
        switch name {
        case .route(_, let arrival): arrival
        case .tour(let title): title
        }
    }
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
    var image: String
    var location: String
    var region: Region
    var singleSeatReservation: Bool
    var type: ServiceType
    var price: Int?
    var currency: CardCurrency
    var additionalServices: String?
    var duration: Int?
    var additionalInformation: String?
    var availability: String?
    var minPeople: Int?
    var maxPeople: Int?
    var isFeatured = false
}
