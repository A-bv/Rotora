//
//  HomeView.swift
//  Rotora
//
//  Created by Alexandre Bevilacqua on 12.08.2024.
//

import ParallaxKit
import SwiftUI

struct HomeView: View {
    private enum Constants {
        static let minimumHeaderHeight: CGFloat = 620
        static let overlap: CGFloat = 50
        static let cardMinHeight: CGFloat = 440
        static let sheetCornerRadius: CGFloat = 42
        static let footerSpacing: CGFloat = 20
        static let footerPadding: CGFloat = 25
        static let shade: [Gradient.Stop] = [
            .init(color: .nightRotora.opacity(0.5), location: 0),
            .init(color: .nightRotora.opacity(0.1), location: 0.2),
            .init(color: .nightRotora.opacity(0.15), location: 0.35),
            .init(color: .nightRotora.opacity(0.88), location: 0.53),
            .init(color: .nightRotora, location: 0.59)
        ]
    }

    @State private var viewModel: ServicesViewModel
    @State private var selectedCard: TripCard?

    init(service: RotoraService) {
        _viewModel = State(initialValue: ServicesViewModel(service: service))
    }

    var body: some View {
        GeometryReader { geometry in
            StretchyHeaderScrollView(
                headerHeight: headerHeight(in: geometry),
                overlap: Constants.overlap,
                cornerRadius: Constants.sheetCornerRadius,
                cardColor: .primaryRotora,
                cardMinHeight: Constants.cardMinHeight
            ) {
                Image(decorative: "homeHeader")
                    .resizable()
                    .scaledToFill()
                    .overlay {
                        LinearGradient(stops: Constants.shade, startPoint: .top, endPoint: .bottom)
                    }
            } headerOverlay: { scrollOffset in
                HomeHeader(scrollOffset: scrollOffset, insets: headerInsets(in: geometry)) { selectedCard = $0 }
            } content: {
                ServicesListView(viewModel: viewModel)
            } footer: {
                WhyFlyRotoraView()
                    .padding(.bottom, Constants.footerSpacing)
                    .padding(.horizontal, Constants.footerPadding)
            }
        }
        .task(id: viewModel.selectedRegion) {
            await viewModel.fetchServices()
        }
        .scrollEdgeEffectHidden(true, for: .bottom)
        .background(.nightRotora)
        .sheet(item: $selectedCard) { card in
            TripDetailView(card: card)
        }
    }

    private func headerHeight(in geometry: GeometryProxy) -> CGFloat {
        let screenHeight = geometry.size.height + geometry.safeAreaInsets.top + geometry.safeAreaInsets.bottom
        return max(screenHeight, Constants.minimumHeaderHeight) + Constants.overlap
    }

    private func headerInsets(in geometry: GeometryProxy) -> EdgeInsets {
        var insets = geometry.safeAreaInsets
        insets.bottom += Constants.overlap
        return insets
    }
}

#Preview {
    HomeView(service: RotoraServiceImpl())
}
