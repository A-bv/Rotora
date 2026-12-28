//
//  ActivityIndicatorView.swift
//  Rotora
//
//  Created by Alexandre Bevilacqua on 21.09.2024.
//

import Accessibility
import SwiftUI

struct ActivityIndicatorView: View {
    private enum Strings {
        static let loading = String(localized: "Loading")
    }

    private let count = 5

    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        indicator
            .frame(maxWidth: .infinity)
            .frame(height: 170)
            .accessibilityElement()
            .accessibilityLabel(Strings.loading)
            .onAppear {
                AccessibilityNotification.Announcement(Strings.loading).post()
            }
    }

    @ViewBuilder
    private var indicator: some View {
        if reduceMotion {
            ProgressView()
        } else {
            rotatingDots
        }
    }

    private var rotatingDots: some View {
        GeometryReader { geometry in
            ForEach(0..<count, id: \.self) { index in
                AnimatedRotatingItemView(index: index, size: geometry.size)
            }
            .frame(width: geometry.size.width, height: geometry.size.height)
        }
    }
}

private struct AnimatedRotatingItemView: View {
    let index: Int
    let size: CGSize
    
    private let frameFactor: CGFloat = 9.0
    
    @State private var scale: CGFloat = 0
    @State private var rotation: Double = 0
    
    var body: some View {
        let animation = Animation
            .timingCurve(0.5, 0.15 + Double(index) / 5, 0.25, 1, duration: 1.5)
            .repeatForever(autoreverses: false)
        
        Circle()
            .frame(width: size.width / frameFactor, height: size.height / frameFactor)
            .scaleEffect(scale)
            .offset(y: size.width / 10 - size.height / 2)
            .rotationEffect(.degrees(rotation))
            .foregroundStyle(Color.primary.opacity(rotation/360))
            .onAppear {
                scale = (5 - CGFloat(index)) / 5
                withAnimation(animation) {
                    rotation = 360
                    scale = (1 + CGFloat(index)) / 5
                }
            }
    }
}

#Preview("Light") {
    ActivityIndicatorView()
        .preferredColorScheme(.light)
}

#Preview("Dark") {
    ActivityIndicatorView()
        .preferredColorScheme(.dark)
}
