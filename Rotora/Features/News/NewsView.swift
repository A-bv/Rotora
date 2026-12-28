//
//  NewsView.swift
//  Rotora
//
//  Created by Alexandre Bevilacqua on 16.08.2024.
//

import SwiftUI

struct NewsView: View {
    private enum Strings {
        static let news = String(localized: "News")
    }
    
    @State private var viewModel: NewsViewModel

    init(service: RotoraService) {
        _viewModel = State(initialValue: NewsViewModel(service: service))
    }
    
    var body: some View {
        NavigationStack {
            ScrollView {
                content
                    .padding(.top, Constants.serviceItemSpacing)
                    .padding(.bottom, Constants.verticalSpacing)
            }
            .background(.primaryRotora)
            .navigationTitle(Strings.news)
            .task {
                await viewModel.fetchNews()
            }
            .announcesLoadedContent(viewModel.state.isLoaded)
        }
    }

    @ViewBuilder
    private var content: some View {
        switch viewModel.state {
        case .loading:
            ActivityIndicatorView()
        case .failed:
            ErrorView {
                await viewModel.fetchNews()
            }
        case .loaded(let articles):
            VStack(alignment: .leading, spacing: Constants.serviceItemSpacing) {
                ForEach(articles) { article in
                    ItemView(item: article)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal, Constants.listPadding)
                }
            }
        }
    }
}

#Preview {
    NewsView(service: RotoraServiceImpl())
}
