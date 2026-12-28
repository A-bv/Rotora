//
//  TabItem.swift
//  Rotora
//
//  Created by Alexandre Bevilacqua on 23.11.2024.
//

import SwiftUI

enum TabItem: CaseIterable, Identifiable {
    case home
    case myTrips
    case book
    case news
    case gifts

    private enum Strings {
        static let home = String(localized: "Home")
        static let myTrips = String(localized: "My trips")
        static let book = String(localized: "Book")
        static let news = String(localized: "News")
        static let gifts = String(localized: "Gifts")
    }

    var id: Self { self }

    var text: String {
        switch self {
        case .home: Strings.home
        case .myTrips: Strings.myTrips
        case .book: Strings.book
        case .news: Strings.news
        case .gifts: Strings.gifts
        }
    }

    var icon: ImageResource {
        switch self {
        case .home: .tabHome
        case .myTrips: .tabTrips
        case .book: .tabBook
        case .news: .tabNews
        case .gifts: .tabGifts
        }
    }

    @ViewBuilder
    func view(service: RotoraService, select: @escaping (TabItem) -> Void) -> some View {
        switch self {
        case .home: HomeView(service: service)
        case .myTrips: MyTripsView { select(.book) }
        case .book: BookingsView()
        case .news: NewsView(service: service)
        case .gifts: GiftsView()
        }
    }
}
