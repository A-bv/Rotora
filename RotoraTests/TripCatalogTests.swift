//
//  TripCatalogTests.swift
//  RotoraTests
//
//  Created by Alexandre Bevilacqua on 27.12.2026.
//

import Testing
import UIKit
@testable import RotoraUITestHost

@MainActor
struct TripCatalogTests {
    @Test func featured_showsFourDifferentTrips() {
        #expect(TripCatalog.featured.count == 4)
        #expect(Set(TripCatalog.featured.map(\.title)).count == 4)
    }

    @Test func everyTrip_hasItsPicture() {
        for trip in TripCatalog.all {
            #expect(UIImage(named: trip.image) != nil, "\(trip.title) has no picture")
        }
    }

    @Test func everyRegion_hasTrips() {
        for region in TripCard.Region.allCases {
            #expect(TripCatalog.all.contains { $0.region == region }, "\(region) has no trips")
        }
    }
}
