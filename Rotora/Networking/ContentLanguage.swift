//
//  ContentLanguage.swift
//  Rotora
//
//  Created by Alexandre Bevilacqua on 04.12.2026.
//

import Foundation

enum ContentLanguage: String {
    case english = "en"
    case french = "fr"

    init(locale: Locale) {
        self = locale.language.languageCode?.identifier == Self.french.rawValue ? .french : .english
    }
}
