//
//  View+LoadedAnnouncement.swift
//  Rotora
//
//  Created by Alexandre Bevilacqua on 27.12.2026.
//

import Accessibility
import SwiftUI

extension View {
    func announcesLoadedContent(_ isLoaded: Bool) -> some View {
        onChange(of: isLoaded) { _, isLoaded in
            guard isLoaded else { return }
            AccessibilityNotification.Announcement(String(localized: "Content loaded")).post()
        }
    }
}
