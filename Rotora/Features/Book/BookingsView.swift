//
//  BookingsView.swift
//  Rotora
//
//  Created by Alexandre Bevilacqua on 16.08.2024.
//

import SwiftUI

struct BookingsView: View {
    private enum Strings {
        static let title = String(localized: "Where to?")
        static let flights = String(localized: "Flights")
        static let sharedTours = String(localized: "Tours by the seat")
        static let privateTours = String(localized: "Tours just for you")
    }

    private enum Constants {
        static let sidePadding: CGFloat = 28
        static let titleSpacing: CGFloat = 16
        static let sectionSpacing: CGFloat = 12
    }

    @State private var destination: TripCard.Destination = .europe
    @State private var selectedCard: TripCard?

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Constants.titleSpacing) {
                Text(Strings.title)
                    .font(.largeTitle.bold())
                    .accessibilityAddTraits(.isHeader)
                    .padding(.horizontal, Constants.sidePadding)
                DestinationPicker(selection: $destination, sidePadding: Constants.sidePadding)
                sections
            }
            .padding(.vertical, Constants.titleSpacing)
        }
        .scrollEdgeEffectStyle(.hard, for: .bottom)
        .background(.primaryRotora)
        .sheet(item: $selectedCard) { card in
            TripDetailView(card: card)
        }
    }

    private var sections: some View {
        VStack(spacing: Constants.sectionSpacing) {
            section(Strings.flights, type: .commute)
            section(Strings.sharedTours, type: .sharedTour)
            section(Strings.privateTours, type: .privateTour)
        }
        .id(destination)
    }

    @ViewBuilder
    private func section(_ title: String, type: TripCard.ServiceType) -> some View {
        let cards = TripCatalog.all.filter { $0.type == type && $0.destination == destination }
        if !cards.isEmpty {
            SectionView(title: title, cards: cards) { selectedCard = $0 }
        }
    }
}

#Preview {
    BookingsView()
}
