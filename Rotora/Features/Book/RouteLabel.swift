//
//  RouteLabel.swift
//  Rotora
//
//  Created by Alexandre Bevilacqua on 19.09.2024.
//

import SwiftUI

struct RouteLabel: View {
    let name: TripCard.Name

    private enum Constants {
        static let spacing: CGFloat = 10
        static let arcSize = CGSize(width: 64, height: 18)
        static let dotSize: CGFloat = 6
        static let dash = StrokeStyle(lineWidth: 2, lineCap: .round, dash: [1, 6])
    }

    var body: some View {
        switch name {
        case .route(let departure, let arrival):
            ViewThatFits(in: .horizontal) {
                HStack(alignment: .lastTextBaseline, spacing: Constants.spacing) {
                    Text(departure)
                    arc
                    Text(arrival)
                }
                .lineLimit(1)
                VStack(alignment: .leading) {
                    Text(departure)
                    Text(arrival)
                }
            }
        case .tour(let title):
            Text(title)
        }
    }

    private var arc: some View {
        RouteArc()
            .stroke(.copperRotora, style: Constants.dash)
            .frame(width: Constants.arcSize.width, height: Constants.arcSize.height)
            .overlay(alignment: .bottomLeading) { dot(.white) }
            .overlay(alignment: .bottomTrailing) { dot(.copperRotora) }
            .alignmentGuide(.lastTextBaseline) { $0[.bottom] }
            .accessibilityHidden(true)
    }

    private func dot(_ color: Color) -> some View {
        Circle()
            .fill(color)
            .frame(width: Constants.dotSize, height: Constants.dotSize)
    }
}

private struct RouteArc: Shape {
    func path(in rect: CGRect) -> Path {
        Path { path in
            path.move(to: CGPoint(x: rect.minX, y: rect.maxY))
            path.addQuadCurve(to: CGPoint(x: rect.maxX, y: rect.maxY), control: CGPoint(x: rect.midX, y: rect.minY - rect.height))
        }
    }
}

#Preview {
    RouteLabel(name: .route(from: "Nice", to: "Monaco"))
        .foregroundStyle(.white)
        .padding()
        .background(.black)
}
