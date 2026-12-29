//
//  DestinationPicker.swift
//  Rotora
//
//  Created by Alexandre Bevilacqua on 15.01.2025.
//

import SwiftUI

struct DestinationPicker: View {
    @Binding var selection: TripCard.Destination
    let sidePadding: CGFloat

    private enum Constants {
        static let spacing: CGFloat = 8
        static let insets = EdgeInsets(top: 11, leading: 18, bottom: 11, trailing: 18)
    }

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: Constants.spacing) {
                ForEach(TripCard.Destination.allCases, id: \.self) { destination in
                    chip(destination)
                }
            }
            .padding(.horizontal, sidePadding)
        }
    }

    private func chip(_ destination: TripCard.Destination) -> some View {
        let isSelected = destination == selection
        return Button {
            selection = destination
        } label: {
            Text(destination.title)
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(isSelected ? Color.primaryRotora : .primary)
                .padding(Constants.insets)
                .background(isSelected ? Color.primary : .lineRotora, in: .capsule)
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}

private extension TripCard.Destination {
    var title: String {
        switch self {
        case .europe: String(localized: "Europe")
        case .usa: String(localized: "United States")
        case .worldwide: String(localized: "World")
        }
    }
}

#Preview {
    @Previewable @State var destination: TripCard.Destination = .europe
    DestinationPicker(selection: $destination, sidePadding: 28)
}
