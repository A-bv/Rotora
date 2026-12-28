//
//  HomeHeader.swift
//  Rotora
//
//  Created by Alexandre Bevilacqua on 13.09.2024.
//

import ParallaxKit
import SwiftUI

struct HomeHeader: View {
    static let sidePadding: CGFloat = 28

    let scrollOffset: CGFloat
    let insets: EdgeInsets
    let onSelect: (TripCard) -> Void

    @Environment(\.dynamicTypeSize) private var dynamicTypeSize

    private enum Strings {
        static let title = String(localized: "Above it all.")
        static let subtitle = String(localized: "Helicopter flights to the city, the coast and the mountains.")
    }

    private enum Constants {
        static let logoHeight: CGFloat = 30
        static let logoTopPadding: CGFloat = 14
        static let tripsSpacing: CGFloat = 24
        static let bottomPadding: CGFloat = 20
        static let titleStyle = StretchyHeaderTitleStyle(
            titleFont: .largeTitle.bold(),
            subtitleFont: .body.weight(.medium),
            color: .whiteRotora,
            spacing: 10,
            padding: EdgeInsets(top: 0, leading: HomeHeader.sidePadding, bottom: 0, trailing: HomeHeader.sidePadding),
            fadeOutDistance: 260
        )
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Image(decorative: "rotoraLogo")
                .resizable()
                .scaledToFit()
                .frame(height: Constants.logoHeight)
                .frame(maxWidth: .infinity)
                .environment(\.colorScheme, .dark)
                .padding(.top, insets.top + Constants.logoTopPadding)
            Spacer()
            StretchyHeaderTitle(title: Strings.title, subtitle: Strings.subtitle, scrollOffset: scrollOffset, style: Constants.titleStyle)
            if dynamicTypeSize < .accessibility2 {
                FeaturedTripsView(onSelect: onSelect)
                    .frame(height: 156)
                    .padding(.top, Constants.tripsSpacing)
            }
        }
        .padding(.bottom, insets.bottom + Constants.bottomPadding)
    }
}
