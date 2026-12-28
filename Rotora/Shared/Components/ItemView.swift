//
//  ItemView.swift
//  Rotora
//
//  Created by Alexandre Bevilacqua on 12.08.2024.
//

import SwiftUI

struct ItemView: View {
    let item: ContentItemModel
    
    var body: some View {
        HStack(spacing: Constants.serviceItemContentSpacing) {
            AsyncImage(url: item.imageURL, transaction: .init(animation: .smooth)) { phase in
                switch phase {
                case .empty where item.imageURL != nil:
                    ProgressView()
                        .frame(width: Constants.imageWidth, height: Constants.imageHeight)
                case .success(let image):
                    image
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .frame(width: Constants.imageWidth, height: Constants.imageHeight)
                        .clipped()
                        .transition(.scale)
                case .empty, .failure:
                    Image(systemName: "photo")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .foregroundStyle(.secondaryTextRotora)
                        .frame(height: Constants.placeholderIconHeight)
                        .frame(width: Constants.imageWidth, height: Constants.imageHeight)
                @unknown default:
                    EmptyView()
                }
            }
            .background(.lineRotora)
            .clipShape(.rect(cornerRadius: Constants.serviceItemImageCornerRadius))
            .accessibilityHidden(true)

            VStack(alignment: .leading) {
                Text(item.title)
                    .foregroundStyle(Color(UIColor.label))
                    .bold()
                if let summary = item.summary {
                    Text(summary)
                        .font(.subheadline)
                        .foregroundStyle(.secondaryTextRotora)
                }
            }
        }
        .focusable()
    }
}
