//
//  CardOverlay.swift
//  Rotora
//
//  Created by Alexandre Bevilacqua on 19.09.2024.
//

import SwiftUI

struct CardOverlay: View {
    let card: TripCard

    @ScaledMetric(relativeTo: .largeTitle) private var minutesSize: CGFloat = 76

    private enum Constants {
        static let padding: CGFloat = 22
        static let textSpacing: CGFloat = 4
        static let unitSpacing: CGFloat = 6
        static let minutesLift: CGFloat = -12
        static let priceInsets = EdgeInsets(top: 7, leading: 13, bottom: 7, trailing: 13)
        static let shade: [Gradient.Stop] = [
            .init(color: .nightRotora.opacity(0.75), location: 0),
            .init(color: .nightRotora.opacity(0.45), location: 0.4),
            .init(color: .nightRotora.opacity(0.3), location: 0.55),
            .init(color: .nightRotora.opacity(0.9), location: 1)
        ]
    }

    var body: some View {
        VStack(alignment: .leading) {
            HStack(alignment: .top) {
                minutes
                Spacer()
                price
            }
            Spacer()
            VStack(alignment: .leading, spacing: Constants.textSpacing) {
                RouteLabel(name: card.name)
                    .font(.title3.bold())
                Text(card.location)
                    .font(.callout)
            }
        }
        .foregroundStyle(.white)
        .padding(Constants.padding)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
        .background(LinearGradient(stops: Constants.shade, startPoint: .top, endPoint: .bottom))
        .dynamicTypeSize(...DynamicTypeSize.xxxLarge)
    }

    @ViewBuilder
    private var minutes: some View {
        if let duration = card.duration {
            HStack(alignment: .lastTextBaseline, spacing: Constants.unitSpacing) {
                Text(verbatim: "\(duration)")
                    .font(.system(size: minutesSize, weight: .bold))
                    .kerning(-3)
                Text(verbatim: "min")
                    .font(.title3.weight(.semibold))
            }
            .lineLimit(1)
            .fixedSize()
            .padding(.vertical, Constants.minutesLift)
        }
    }

    @ViewBuilder
    private var price: some View {
        if let priceTag = card.priceTag {
            Text(priceTag)
                .font(.footnote.bold())
                .multilineTextAlignment(.center)
                .foregroundStyle(.nightRotora)
                .padding(Constants.priceInsets)
                .background(.whiteRotora, in: .capsule)
        }
    }
}
