//
//  TripCardTests.swift
//  RotoraTests
//
//  Created by Alexandre Bevilacqua on 22.12.2026.
//

import Foundation
import Testing
@testable import RotoraUITestHost

@MainActor
struct TripCardTests {
    private func card(name: TripCard.Name = .tour("Trip"), price: Int?, currency: TripCard.CardCurrency = .usDollar, duration: Int? = nil) -> TripCard {
        TripCard(
            name: name,
            image: "monaco",
            location: "Nice, France",
            destination: .europe,
            singleSeatReservation: false,
            type: .privateTour,
            price: price,
            currency: currency,
            duration: duration)
    }

    @Test(arguments: [(TripCard.CardCurrency.usDollar, "$"), (.euro, "€")])
    func priceTag_showsThePriceAndItsCurrencySymbol(currency: TripCard.CardCurrency, symbol: String) throws {
        let tag = try #require(card(price: 195, currency: currency).priceTag)
        #expect(tag.contains("195"))
        #expect(tag.contains(symbol))
        #expect(!tag.contains("•"))
    }

    @Test func priceTag_withoutAPrice_isNil() {
        #expect(card(price: nil).priceTag == nil)
    }

    @Test(arguments: [(30, ["30"]), (90, ["1", "30"])])
    func durationTag_showsHoursAndMinutes(minutes: Int, numbers: [String]) throws {
        let tag = try #require(card(price: nil, duration: minutes).durationTag)
        let shownNumbers = tag.split(whereSeparator: { !$0.isNumber }).map(String.init)
        #expect(shownNumbers == numbers)
    }

    @Test func aRoute_showsBothEndsAndIsShortenedToItsArrival() {
        let route = card(name: .route(from: "Geneva", to: "Saint-Tropez - Port"), price: nil)
        #expect(route.title == "Geneva - Saint-Tropez - Port")
        #expect(route.shortTitle == "Saint-Tropez - Port")
    }

    @Test func aTour_keepsItsWholeTitle() {
        let tour = card(name: .tour("Sunset - Santorini"), price: nil)
        #expect(tour.title == "Sunset - Santorini")
        #expect(tour.shortTitle == "Sunset - Santorini")
    }

    @Test func spokenSummary_saysTheTitlePlacePriceAndDuration() throws {
        let trip = card(name: .route(from: "Nice", to: "Monaco"), price: 180, duration: 7)
        for part in [trip.title, trip.location, try #require(trip.priceTag), try #require(trip.durationTag)] {
            #expect(trip.spokenSummary.contains(part))
        }
    }

    @Test func durationTag_withoutADuration_isNil() {
        #expect(card(price: nil).durationTag == nil)
    }
}
