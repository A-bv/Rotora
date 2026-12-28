//
//  MainView.swift
//  Rotora
//
//  Created by Alexandre Bevilacqua on 16.08.2024.
//

import SwiftUI

struct MainView: View {
    @Environment(\.rotoraService) private var service
    @State private var selectedTab: TabItem = .home

    init() {
        UINavigationBar.useRoundedTitles()
    }

    var body: some View {
        TabView(selection: $selectedTab) {
            ForEach(TabItem.allCases) { item in
                Tab(value: item) {
                    item.view(service: service) { selectedTab = $0 }
                        .tint(Color?.none)
                } label: {
                    Image(item.icon)
                        .accessibilityLabel(item.text)
                }
            }
        }
        .tint(selectedTab == .home ? .homeTabRotora : nil)
        .fontDesign(.rounded)
    }
}

#Preview {
    MainView()
}
