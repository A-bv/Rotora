//
//  TripDetailView.swift
//  Rotora
//
//  Created by Alexandre Bevilacqua on 04.12.2026.
//

import SwiftUI

struct TripDetailView: View {
    private enum Strings {
        static let close = String(localized: "Close")
        static let price = String(localized: "Price")
        static let onRequest = String(localized: "On request")
        static let booking = String(localized: "Booking")
        static let perSeat = String(localized: "Per seat")
        static let privateAircraft = String(localized: "Private aircraft")
        static let passengers = String(localized: "Passengers")
        static let included = String(localized: "Included")
        static let availability = String(localized: "Availability")
    }

    private enum Constants {
        static let imageHeight: CGFloat = 420
        static let overlap: CGFloat = 42
        static let sheetCornerRadius: CGFloat = 42
        static let contentSpacing: CGFloat = 24
        static let titleSpacing: CGFloat = 4
        static let rowPadding: CGFloat = 16
        static let cardCornerRadius: CGFloat = 24
        static let contentPadding: CGFloat = 28
        static let flightSpacing: CGFloat = 20
    }

    let card: TripCard

    @Environment(\.dismiss) private var dismiss
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: -Constants.overlap) {
                    header
                    VStack(alignment: .leading, spacing: Constants.contentSpacing) {
                        titleBlock
                        flight
                        details
                    }
                    .padding(Constants.contentPadding)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(.primaryRotora, in: .rect(topLeadingRadius: Constants.sheetCornerRadius, topTrailingRadius: Constants.sheetCornerRadius))
                }
            }
            .ignoresSafeArea(edges: .top)
            .background(.primaryRotora)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(Strings.close, systemImage: "xmark") {
                        dismiss()
                    }
                }
            }
        }
    }

    private var header: some View {
        Color.clear
            .frame(height: Constants.imageHeight)
            .overlay {
                Image(card.image)
                    .resizable()
                    .scaledToFill()
            }
            .clipped()
            .accessibilityHidden(true)
    }

    private var titleBlock: some View {
        VStack(alignment: .leading, spacing: Constants.titleSpacing) {
            Text(card.title)
                .font(.largeTitle.bold())
                .accessibilityAddTraits(.isHeader)
            Text(card.location)
                .font(.title3)
                .foregroundStyle(.secondaryTextRotora)
        }
    }

    @ViewBuilder
    private var flight: some View {
        let layout = dynamicTypeSize.isAccessibilitySize
            ? AnyLayout(VStackLayout(alignment: .leading, spacing: Constants.flightSpacing))
            : AnyLayout(HStackLayout(spacing: Constants.flightSpacing))
        layout {
            if let duration = card.duration {
                FlightDial(minutes: duration)
            }
            VStack(alignment: .leading, spacing: Constants.titleSpacing) {
                if let durationTag = card.durationTag {
                    Text("\(durationTag) in the air")
                        .font(.headline)
                }
                if let information = card.additionalInformation {
                    Text(information)
                        .foregroundStyle(.secondaryTextRotora)
                }
            }
        }
        .accessibilityElement(children: .combine)
        .focusable()
    }

    private var details: some View {
        VStack(spacing: 0) {
            row(Strings.price, value: card.priceTag ?? Strings.onRequest)
            row(Strings.booking, value: card.singleSeatReservation ? Strings.perSeat : Strings.privateAircraft)
            if let passengers {
                row(Strings.passengers, value: passengers)
            }
            if let services = card.additionalServices {
                row(Strings.included, value: services)
            }
            if let availability = card.availability {
                row(Strings.availability, value: availability)
            }
        }
        .padding(.horizontal, Constants.rowPadding)
        .background(.cardRotora, in: .rect(cornerRadius: Constants.cardCornerRadius))
        .focusable()
    }

    private var passengers: String? {
        guard let minPeople = card.minPeople, let maxPeople = card.maxPeople else { return nil }
        return minPeople == maxPeople ? "\(maxPeople)" : "\(minPeople)–\(maxPeople)"
    }

    private func row(_ title: String, value: String) -> some View {
        LabeledContent(title) {
            Text(value)
                .multilineTextAlignment(.trailing)
                .foregroundStyle(.secondaryTextRotora)
        }
        .padding(.vertical, Constants.rowPadding)
    }
}

#Preview {
    TripDetailView(card: TripCatalog.all[0])
}
