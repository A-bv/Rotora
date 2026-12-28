//
//  SectionView.swift
//  Rotora
//
//  Created by Alexandre Bevilacqua on 15.01.2025.
//

import ParallaxKit
import SwiftUI

struct SectionView: View {
    var title: String
    var cards: [TripCard]
    var onSelect: (TripCard) -> Void

    private enum Constants {
        static let sectionTitlePadding: CGFloat = 10
        static let outerPadding: CGFloat = 28
        static let topPadding: CGFloat = 10
        static let sectionHeight: CGFloat = 320
        static let carouselStyle = ParallaxCarouselStyle(cardSpacing: 10, horizontalPadding: outerPadding, cardWidthInset: 72, cornerRadius: 34)
    }

    var body: some View {
        VStack(alignment: .leading) {
            Text(title)
                .font(.title2.bold())
                .accessibilityAddTraits(.isHeader)
                .padding(.leading, Constants.outerPadding)
                .padding(.bottom, Constants.sectionTitlePadding)
                .padding(.top, Constants.topPadding)

            ParallaxCarousel(cards, style: Constants.carouselStyle) { card in
                Image(decorative: card.image)
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .allowsHitTesting(false)
            } overlay: { card in
                Button {
                    onSelect(card)
                } label: {
                    CardOverlay(card: card)
                        .contentShape(.rect)
                }
                .buttonStyle(.plain)
                .accessibilityLabel(card.spokenSummary)
            }
            .frame(height: Constants.sectionHeight)
        }
    }
}

#Preview {
    SectionView(title: "Test", cards: Array(TripCatalog.all.prefix(3))) { _ in }
}
