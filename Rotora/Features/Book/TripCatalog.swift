//
//  TripCatalog.swift
//  Rotora
//
//  Created by Alexandre Bevilacqua on 24.12.2026.
//

import Foundation

enum TripCatalog {
    static let all = singleSeatCommutes + charters + sharedTours + privateTours
    static let featured = all.filter(\.isFeatured)

    private static let singleSeatCommutes: [TripCard] = [
        .init(
            name: .route(from: String(localized: "Manhattan"), to: String(localized: "JFK")),
            image: "manhattan",
            location: String(localized: "New York, USA"),
            destination: .usa,
            singleSeatReservation: true,
            type: .commute,
            price: 210,
            currency: .usDollar,
            additionalServices: String(localized: "Drinks in the lounge."),
            duration: 8,
            additionalInformation: String(localized: "Flights every half hour on weekdays."),
            minPeople: 1,
            maxPeople: 1
        ),
        .init(
            name: .route(from: String(localized: "Manhattan"), to: String(localized: "Montauk")),
            image: "montauk",
            location: String(localized: "New York, USA"),
            destination: .usa,
            singleSeatReservation: true,
            type: .commute,
            price: 780,
            currency: .usDollar,
            duration: 45,
            additionalInformation: String(localized: "The whole of Long Island passes under the window."),
            availability: String(localized: "Fridays to Mondays, May to September."),
            minPeople: 1,
            maxPeople: 1
        ),
        .init(
            name: .route(from: String(localized: "Nice"), to: String(localized: "Monaco")),
            image: "monaco",
            location: String(localized: "French Riviera"),
            destination: .europe,
            singleSeatReservation: true,
            type: .commute,
            price: 180,
            currency: .euro,
            additionalServices: String(localized: "Car to your hotel."),
            duration: 7,
            additionalInformation: String(localized: "By road, the same trip can take an hour."),
            minPeople: 1,
            maxPeople: 1,
            isFeatured: true
        ),
        .init(
            name: .route(from: String(localized: "Naples"), to: String(localized: "Capri")),
            image: "capri",
            location: String(localized: "Italy"),
            destination: .europe,
            singleSeatReservation: true,
            type: .commute,
            price: 240,
            currency: .euro,
            duration: 20,
            additionalInformation: String(localized: "You see the Faraglioni rocks just before landing."),
            availability: String(localized: "April to October."),
            minPeople: 1,
            maxPeople: 1,
            isFeatured: true
        ),
    ]

    private static let charters: [TripCard] = [
        .init(
            name: .route(from: String(localized: "Las Vegas"), to: String(localized: "Grand Canyon")),
            image: "grandCanyon",
            location: String(localized: "Nevada, USA"),
            destination: .usa,
            singleSeatReservation: false,
            type: .commute,
            price: 2900,
            currency: .usDollar,
            additionalServices: String(localized: "Picnic by the river."),
            duration: 50,
            additionalInformation: String(localized: "You land at the bottom of the canyon."),
            minPeople: 1,
            maxPeople: 6
        ),
        .init(
            name: .route(from: String(localized: "Geneva"), to: String(localized: "Chamonix")),
            image: "chamonix",
            location: String(localized: "Alps"),
            destination: .europe,
            singleSeatReservation: false,
            type: .commute,
            price: 1700,
            currency: .euro,
            additionalServices: String(localized: "Room for skis."),
            duration: 25,
            minPeople: 1,
            maxPeople: 5,
            isFeatured: true
        ),
        .init(
            name: .tour(String(localized: "Your own route")),
            image: "openSea",
            location: String(localized: "Worldwide"),
            destination: .worldwide,
            singleSeatReservation: false,
            type: .commute,
            currency: .usDollar,
            additionalInformation: String(localized: "Tell us where and when. We find the aircraft and the pilot.")
        ),
        .init(
            name: .route(from: String(localized: "Dubai"), to: String(localized: "Abu Dhabi")),
            image: "dubai",
            location: String(localized: "United Arab Emirates"),
            destination: .worldwide,
            singleSeatReservation: false,
            type: .commute,
            price: 3200,
            currency: .usDollar,
            duration: 40,
            additionalInformation: String(localized: "The route follows the coast from one city to the other."),
            minPeople: 1,
            maxPeople: 6
        ),
    ]

    private static let sharedTours: [TripCard] = [
        .init(
            name: .tour(String(localized: "Santorini at sunset")),
            image: "santorini",
            location: String(localized: "Greece"),
            destination: .europe,
            singleSeatReservation: true,
            type: .sharedTour,
            price: 190,
            currency: .euro,
            duration: 20,
            additionalInformation: String(localized: "One loop around the crater, with the white villages on the cliff."),
            availability: String(localized: "Every evening, weather permitting."),
            minPeople: 1,
            maxPeople: 1,
            isFeatured: true
        ),
        .init(
            name: .tour(String(localized: "Verdon Gorge")),
            image: "verdon",
            location: String(localized: "Provence, France"),
            destination: .europe,
            singleSeatReservation: true,
            type: .sharedTour,
            price: 260,
            currency: .euro,
            duration: 35,
            additionalInformation: String(localized: "Turquoise water, 700 meters of cliffs and lavender fields in July."),
            minPeople: 1,
            maxPeople: 1
        ),
    ]

    private static let privateTours: [TripCard] = [
        .init(
            name: .tour(String(localized: "Around the Matterhorn")),
            image: "matterhorn",
            location: String(localized: "Zermatt, Switzerland"),
            destination: .europe,
            singleSeatReservation: false,
            type: .privateTour,
            price: 1450,
            currency: .euro,
            duration: 30,
            additionalInformation: String(localized: "You see all four faces of the mountain, then the glaciers behind it."),
            availability: String(localized: "Mornings, when the air is calm."),
            minPeople: 1,
            maxPeople: 5
        ),
        .init(
            name: .tour(String(localized: "Lake Como")),
            image: "como",
            location: String(localized: "Italy"),
            destination: .europe,
            singleSeatReservation: false,
            type: .privateTour,
            price: 1300,
            currency: .euro,
            additionalServices: String(localized: "Coffee stop in Bellagio."),
            duration: 30,
            additionalInformation: String(localized: "From Como to Bellagio, over the villas and their gardens."),
            minPeople: 1,
            maxPeople: 5
        ),
    ]
}
