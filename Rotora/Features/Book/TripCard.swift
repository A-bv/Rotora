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
    
    enum Destination: CaseIterable {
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
    
    let id = UUID()
    let name: Name
    let image: String
    let location: String
    let destination: Destination
    let singleSeatReservation: Bool
    let type: ServiceType
    let price: Int?
    let currency: CardCurrency
    let additionalServices: String?
    let duration: Int?
    let additionalInformation: String?
    let availability: String?
    let minPeople: Int?
    let maxPeople: Int?
    let isFeatured: Bool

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

    init(
        name: Name,
        image: String,
        location: String,
        destination: Destination,
        singleSeatReservation: Bool,
        type: ServiceType,
        price: Int? = nil,
        currency: CardCurrency,
        additionalServices: String? = nil,
        duration: Int? = nil,
        additionalInformation: String? = nil,
        availability: String? = nil,
        minPeople: Int? = nil,
        maxPeople: Int? = nil,
        isFeatured: Bool = false
    ) {
        self.name = name
        self.image = image
        self.location = location
        self.destination = destination
        self.singleSeatReservation = singleSeatReservation
        self.type = type
        self.price = price
        self.currency = currency
        self.additionalServices = additionalServices
        self.duration = duration
        self.additionalInformation = additionalInformation
        self.availability = availability
        self.minPeople = minPeople
        self.maxPeople = maxPeople
        self.isFeatured = isFeatured
    }
}
