//
//  GiftsView.swift
//  Rotora
//
//  Created by Alexandre Bevilacqua on 16.08.2024.
//

import SwiftUI

struct GiftsView: View {
    private enum Strings {
        static let title = String(localized: "Gifts")
        static let note = String(localized: "Rotora is an invented brand: nothing here is for sale.")
    }

    private enum Constants {
        static let imageHeight: CGFloat = 220
        static let imageCornerRadius: CGFloat = 20
        static let rowSpacing: CGFloat = 4
        static let rowPadding: CGFloat = 8
    }

    var body: some View {
        NavigationStack {
            List {
                Section {
                    ForEach(GiftItem.all) { item in
                        row(item)
                    }
                } header: {
                    header
                } footer: {
                    Text(Strings.note)
                        .foregroundStyle(.secondaryTextRotora)
                        .keyboardReachableInList()
                }
            }
            .scrollContentBackground(.hidden)
            .background(.primaryRotora)
            .navigationTitle(Strings.title)
        }
    }

    private var header: some View {
        Color.clear
            .frame(height: Constants.imageHeight)
            .overlay {
                Image(decorative: "gifts")
                    .resizable()
                    .scaledToFill()
            }
            .clipShape(.rect(cornerRadius: Constants.imageCornerRadius))
            .listRowInsets(EdgeInsets())
            .padding(.bottom)
    }

    private func row(_ item: GiftItem) -> some View {
        Label {
            VStack(alignment: .leading, spacing: Constants.rowSpacing) {
                Text(item.title)
                    .font(.headline)
                Text(item.summary)
                    .font(.subheadline)
                    .foregroundStyle(.secondaryTextRotora)
                Text(item.priceTag)
                    .font(.subheadline.bold())
            }
        } icon: {
            Image(systemName: item.icon)
                .foregroundStyle(.tint)
        }
        .padding(.vertical, Constants.rowPadding)
        .keyboardReachableInList()
    }
}

#Preview {
    GiftsView()
}
