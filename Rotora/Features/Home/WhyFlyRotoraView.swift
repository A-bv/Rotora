//
//  WhyFlyRotoraView.swift
//  Rotora
//
//  Created by Alexandre Bevilacqua on 18.08.2024.
//

import SwiftUI

struct WhyFlyRotoraView: View {
    private enum Strings {
        static let title = String(localized: "Good to know")
        static let timeTitle = String(localized: "Minutes, not hours")
        static let timeDescription = String(localized: "Nice to Monaco takes 7 minutes in the air.")
        static let viewTitle = String(localized: "Every seat has a view")
        static let viewDescription = String(localized: "Large windows on both sides, and a headset for everyone.")
        static let luggageTitle = String(localized: "Pack light")
        static let luggageDescription = String(localized: "One soft bag of up to 10 kg per person.")
        static let helpTitle = String(localized: "The weather decides")
        static let helpDescription = String(localized: "If we can't fly, we move your trip or refund it.")
    }

    var body: some View {
        VStack(alignment: .leading, spacing: Constants.verticalSpacing) {
            Text(Strings.title)
                .foregroundStyle(.whiteRotora)
                .font(.title)
                .fontWeight(.bold)
                .accessibilityAddTraits(.isHeader)
                .padding()

            FeatureView(icon: "clock", title: Strings.timeTitle, description: Strings.timeDescription)

            FeatureView(icon: "mountain.2", title: Strings.viewTitle, description: Strings.viewDescription)

            FeatureView(icon: "suitcase.rolling", title: Strings.luggageTitle, description: Strings.luggageDescription)

            FeatureView(icon: "message", title: Strings.helpTitle, description: Strings.helpDescription)
        }
    }
}

#Preview {
    WhyFlyRotoraView()
        .background(.black)
}
