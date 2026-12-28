//
//  FlightDial.swift
//  Rotora
//
//  Created by Alexandre Bevilacqua on 19.09.2024.
//

import SwiftUI

struct FlightDial: View {
    let minutes: Int

    @ScaledMetric(relativeTo: .largeTitle) private var size: CGFloat = 148

    private enum Constants {
        static let tickCount = 60
        static let ticksPerMark = 5
        static let ringInset: CGFloat = 20
        static let ringWidth: CGFloat = 9
        static let minutesPerTurn: CGFloat = 60
        static let numberScale: CGFloat = 0.32
    }

    var body: some View {
        ZStack {
            ForEach(0..<Constants.tickCount, id: \.self) { index in
                tick(isMark: index.isMultiple(of: Constants.ticksPerMark))
                    .rotationEffect(.degrees(Double(index) * 360 / Double(Constants.tickCount)))
            }
            Circle()
                .stroke(.lineRotora, lineWidth: Constants.ringWidth)
                .padding(Constants.ringInset)
            Circle()
                .trim(from: 0, to: min(CGFloat(minutes) / Constants.minutesPerTurn, 1))
                .stroke(.tint, style: StrokeStyle(lineWidth: Constants.ringWidth, lineCap: .round))
                .rotationEffect(.degrees(-90))
                .padding(Constants.ringInset)
            VStack(spacing: -4) {
                Text(verbatim: "\(minutes)")
                    .font(.system(size: size * Constants.numberScale, weight: .bold))
                Text(verbatim: "min")
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.secondaryTextRotora)
            }
        }
        .frame(width: size, height: size)
        .accessibilityHidden(true)
    }

    private func tick(isMark: Bool) -> some View {
        Capsule()
            .fill(.secondaryTextRotora.opacity(isMark ? 1 : 0.45))
            .frame(width: isMark ? 2 : 1, height: isMark ? 10 : 6)
            .frame(maxHeight: .infinity, alignment: .top)
    }
}

#Preview {
    FlightDial(minutes: 7)
}
