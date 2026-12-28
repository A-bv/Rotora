//
//  ServicesListView.swift
//  Rotora
//
//  Created by Alexandre Bevilacqua on 14.09.2024.
//

import SwiftUI

struct ServicesListView: View {
    private enum Strings {
        static let region = String(localized: "Region")
    }

    @Bindable var viewModel: ServicesViewModel
    
    var body: some View {
        VStack(spacing: 0) {
            regionPicker
            content
        }
        .announcesLoadedContent(viewModel.state.isLoaded)
    }

    private var regionPicker: some View {
        Picker(Strings.region, selection: $viewModel.selectedRegion) {
            ForEach(ServiceRegion.allCases, id: \.self) { region in
                Text(region.title).tag(region)
            }
        }
        .pickerStyle(.segmented)
        .padding(.horizontal, Constants.listPadding)
    }

    @ViewBuilder
    private var content: some View {
        switch viewModel.state {
        case .loading:
            ActivityIndicatorView()
        case .failed:
            ErrorView {
                await viewModel.fetchServices()
            }
            .padding(.top, Constants.serviceItemListTopSpace)
        case .loaded(let services):
            VStack(alignment: .leading, spacing: Constants.serviceItemSpacing) {
                ForEach(services) { service in
                    ItemView(item: service)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal, Constants.listPadding)
                }
            }
            .padding(.top, Constants.serviceItemListTopSpace)
            .padding(.bottom, Constants.verticalSpacing)
        }
    }
}
