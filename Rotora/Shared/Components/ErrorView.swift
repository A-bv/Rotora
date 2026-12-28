//
//  ErrorView.swift
//  Rotora
//
//  Created by Alexandre Bevilacqua on 02.11.2026.
//

import Accessibility
import SwiftUI

struct ErrorView: View {
    private enum Strings {
        static let loadingError = String(localized: "Unable to load content. Check your connection and try again.")
        static let retry = String(localized: "Retry")
    }

    let retry: () async -> Void

    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: "wifi.exclamationmark")
                .font(.largeTitle)
                .foregroundStyle(.secondaryTextRotora)
                .accessibilityHidden(true)
            Text(Strings.loadingError)
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondaryTextRotora)
            Button(Strings.retry) {
                Task { await retry() }
            }
            .buttonStyle(.bordered)
        }
        .padding(Constants.listPadding)
        .frame(maxWidth: .infinity)
        .onAppear {
            AccessibilityNotification.Announcement(Strings.loadingError).post()
        }
    }
}

#Preview {
    ErrorView(retry: {})
}
