//
//  RegionPicker.swift
//  Rotora
//
//  Created by Alexandre Bevilacqua on 15.01.2025.
//

import SwiftUI

struct RegionPicker: View {
    @Binding var selection: TripCard.Region
    let sidePadding: CGFloat

    private enum Constants {
        static let spacing: CGFloat = 8
        static let insets = EdgeInsets(top: 11, leading: 18, bottom: 11, trailing: 18)
    }

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: Constants.spacing) {
                ForEach(TripCard.Region.allCases, id: \.self) { region in
                    chip(region)
                }
            }
            .padding(.horizontal, sidePadding)
        }
    }

    private func chip(_ region: TripCard.Region) -> some View {
        let isSelected = region == selection
        return Button {
            selection = region
        } label: {
            Text(region.title)
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(isSelected ? Color.primaryRotora : .primary)
                .padding(Constants.insets)
                .background(isSelected ? Color.primary : .lineRotora, in: .capsule)
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}

private extension TripCard.Region {
    var title: String {
        switch self {
        case .europe: String(localized: "Europe")
        case .usa: String(localized: "United States")
        case .worldwide: String(localized: "World")
        }
    }
}

#Preview {
    @Previewable @State var region: TripCard.Region = .europe
    RegionPicker(selection: $region, sidePadding: 28)
}
