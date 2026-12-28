//
//  UITestHostApp.swift
//  RotoraUITestHost
//
//  Created by Alexandre Bevilacqua on 04.12.2026.
//

import SwiftUI

@main
struct UITestHostApp: App {
    private let isRunningUnitTests = ProcessInfo.processInfo.environment["XCTestConfigurationFilePath"] != nil

    private let colorScheme: ColorScheme? = ProcessInfo.processInfo.arguments.contains("-UITestDarkMode") ? .dark : nil

    init() {
        URLProtocol.registerClass(RecordedImageProtocol.self)
    }

    var body: some Scene {
        WindowGroup {
            if !isRunningUnitTests {
                MainView()
                    .environment(\.rotoraService, RotoraServiceImpl(session: RecordedDataSession()))
                    .preferredColorScheme(colorScheme)
            }
        }
    }
}
