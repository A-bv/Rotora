//
//  UINavigationBar+RoundedTitles.swift
//  Rotora
//
//  Created by Alexandre Bevilacqua on 27.12.2026.
//

import UIKit

extension UINavigationBar {
    static func useRoundedTitles() {
        appearance().largeTitleTextAttributes = [.font: roundedFont(for: .largeTitle, weight: .bold)]
        appearance().titleTextAttributes = [.font: roundedFont(for: .headline, weight: .semibold)]
    }

    private static func roundedFont(for style: UIFont.TextStyle, weight: UIFont.Weight) -> UIFont {
        let defaultSize = UITraitCollection(preferredContentSizeCategory: .large)
        let size = UIFont.preferredFont(forTextStyle: style, compatibleWith: defaultSize).pointSize
        let font = UIFont.systemFont(ofSize: size, weight: weight)
        let descriptor = font.fontDescriptor.withDesign(.rounded) ?? font.fontDescriptor
        return UIFontMetrics(forTextStyle: style).scaledFont(for: UIFont(descriptor: descriptor, size: size))
    }
}
