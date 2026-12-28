//
//  MyTripsView.swift
//  Rotora
//
//  Created by Alexandre Bevilacqua on 04.12.2026.
//

import SwiftUI

struct MyTripsView: View {
    private enum Strings {
        static let title = String(localized: "My trips")
        static let emptyTitle = String(localized: "No trips yet")
        static let emptyDescription = String(localized: "Your upcoming and past flights will appear here.")
        static let seeTrips = String(localized: "See trips")
    }

    let onSeeTrips: () -> Void

    var body: some View {
        NavigationStack {
            ContentUnavailableView {
                Label(Strings.emptyTitle, image: .tabBook)
            } description: {
                Text(Strings.emptyDescription)
                    .foregroundStyle(.secondaryTextRotora)
            } actions: {
                Button(Strings.seeTrips, action: onSeeTrips)
                    .buttonStyle(.borderedProminent)
                    .foregroundStyle(.primaryRotora)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(.primaryRotora)
            .navigationTitle(Strings.title)
        }
    }
}

#Preview {
    MyTripsView {}
}
