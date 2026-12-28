//
//  View+KeyboardReachableInList.swift
//  Rotora
//
//  Created by Alexandre Bevilacqua on 28.12.2026.
//

import SwiftUI

extension View {
    func keyboardReachableInList() -> some View {
        Button { } label: { self }
            .buttonStyle(UnchangedLookButtonStyle())
            .accessibilityElement(children: .combine)
            .accessibilityRemoveTraits(.isButton)
            .accessibilityAddTraits(.isStaticText)
    }
}

private struct UnchangedLookButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
    }
}
