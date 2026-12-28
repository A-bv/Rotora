//
//  FeatureView.swift
//  Rotora
//
//  Created by Alexandre Bevilacqua on 13.09.2024.
//

import SwiftUI

struct FeatureView: View {
    let icon: String
    let title: String
    let description: String
    
    var body: some View {
        HStack(alignment: .top, spacing: Constants.iconTitleSpacing) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundStyle(.copperRotora)
                .frame(width: Constants.iconSize, height: Constants.iconSize)
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: Constants.titleDescriptionSpacing) {
                Text(title)
                    .foregroundStyle(Color.whiteRotora)
                    .font(.headline)
                    .fontWeight(.bold)
                    .accessibilityAddTraits(.isHeader)
                
                Text(description)
                    .font(.subheadline)
                    .foregroundStyle(.whiteRotora.opacity(0.75))
            }
        }
        .focusable()
    }
}

