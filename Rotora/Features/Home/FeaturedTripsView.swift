//
//  FeaturedTripsView.swift
//  Rotora
//
//  Created by Alexandre Bevilacqua on 13.09.2024.
//

import SwiftUI

struct FeaturedTripsView: View {
    let onSelect: (TripCard) -> Void

    private enum Constants {
        static let size = CGSize(width: 148, height: 156)
        static let spacing: CGFloat = 12
        static let cornerRadius: CGFloat = 26
        static let textPadding: CGFloat = 14
    }

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: Constants.spacing) {
                ForEach(TripCatalog.featured) { card in
                    Button {
                        onSelect(card)
                    } label: {
                        tile(card)
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel(card.spokenSummary)
                }
            }
            .scrollTargetLayout()
        }
        .contentMargins(.horizontal, HomeHeader.sidePadding, for: .scrollContent)
        .scrollTargetBehavior(.viewAligned)
        .dynamicTypeSize(...DynamicTypeSize.xxLarge)
    }

    private func tile(_ card: TripCard) -> some View {
        Color.clear
            .frame(width: Constants.size.width, height: Constants.size.height)
            .overlay {
                Image(decorative: card.image)
                    .resizable()
                    .scaledToFill()
            }
            .overlay {
                LinearGradient(colors: [.nightRotora.opacity(0.2), .nightRotora.opacity(0.95)], startPoint: .top, endPoint: .bottom)
            }
            .overlay(alignment: .bottomLeading) {
                VStack(alignment: .leading) {
                    Text(card.shortTitle)
                        .font(.headline)
                        .foregroundStyle(.white)
                        .lineLimit(2)
                    if let durationTag = card.durationTag {
                        Text(durationTag)
                            .font(.subheadline.weight(.semibold))
                            .foregroundStyle(.copperRotora)
                    }
                }
                .padding(Constants.textPadding)
            }
            .clipShape(.rect(cornerRadius: Constants.cornerRadius))
            .contentShape(.rect(cornerRadius: Constants.cornerRadius))
    }
}
