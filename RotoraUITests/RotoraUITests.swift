//
//  RotoraUITests.swift
//  RotoraUITests
//
//  Created by Alexandre Bevilacqua on 12.08.2024.
//

import XCTest

final class RotoraUITests: XCTestCase {
    private enum Constants {
        static let homeTab = "Home"
        static let myTripsTab = "My trips"
        static let bookTab = "Book"
        static let newsTab = "News"
        static let giftsTab = "Gifts"
        static let usaService = "Airport hops"
        static let europeRegion = "Europe"
        static let europeService = "Riviera shuttle"
        static let article = "Lighter on the ears"
        static let retry = "Retry"
        static let tripTitle = "Nice - Monaco"
        static let close = "Close"
        static let seeTrips = "See trips"
        static let bookTitle = "Where to?"
        static let tabBarBlurHeight: CGFloat = 40
        static let tripCardMinHeight: CGFloat = 150
        static let failureArgument = "-UITestNetworkFailure"
        static let darkModeArgument = "-UITestDarkMode"
        static let timeout: TimeInterval = 15
    }

    override func setUpWithError() throws {
        continueAfterFailure = false
    }

    @MainActor
    func testHomeShowsTheServicesOfTheSelectedRegion() {
        let app = launchedApp()
        XCTAssertTrue(app.staticTexts[Constants.usaService].waitForExistence(timeout: Constants.timeout))

        app.swipeUp()
        app.buttons[Constants.europeRegion].tap()

        XCTAssertTrue(app.staticTexts[Constants.europeService].waitForExistence(timeout: Constants.timeout))
        XCTAssertFalse(app.staticTexts[Constants.usaService].exists)
    }

    @MainActor
    func testNewsShowsTheArticles() {
        let app = launchedApp()
        openTab(Constants.newsTab, in: app)

        XCTAssertTrue(app.staticTexts[Constants.article].waitForExistence(timeout: Constants.timeout))
    }

    @MainActor
    func testFailedLoadingShowsRetry() {
        let app = launchedApp(arguments: [Constants.failureArgument])

        XCTAssertTrue(app.buttons[Constants.retry].waitForExistence(timeout: Constants.timeout))
        openTab(Constants.newsTab, in: app)
        XCTAssertTrue(app.buttons[Constants.retry].waitForExistence(timeout: Constants.timeout))
    }

    @MainActor
    func testTripCardOpensAndClosesItsDetails() {
        let app = launchedApp()
        openTab(Constants.bookTab, in: app)

        let card = app.buttons.matching(NSPredicate(format: "label CONTAINS %@", Constants.tripTitle)).firstMatch
        XCTAssertTrue(card.waitForExistence(timeout: Constants.timeout))
        card.tap()
        let close = app.buttons[Constants.close]
        XCTAssertTrue(close.waitForExistence(timeout: Constants.timeout))

        close.tap()

        XCTAssertTrue(close.waitForNonExistence(timeout: Constants.timeout))
        XCTAssertTrue(card.exists)
    }

    @MainActor
    func testEmptyTripsLeadToTheBookTab() {
        let app = launchedApp()
        openTab(Constants.myTripsTab, in: app)

        app.buttons[Constants.seeTrips].tap()

        XCTAssertTrue(app.staticTexts[Constants.bookTitle].waitForExistence(timeout: Constants.timeout))
        XCTAssertTrue(app.tabBars.buttons[Constants.bookTab].isSelected)
    }

    @MainActor
    func testScreensHaveNoAccessibilityIssuesInLightMode() throws {
        try auditEveryScreen()
    }

    @MainActor
    func testScreensHaveNoAccessibilityIssuesInDarkMode() throws {
        try auditEveryScreen(arguments: [Constants.darkModeArgument])
    }

    @MainActor
    private func auditEveryScreen(arguments: [String] = []) throws {
        let app = launchedApp(arguments: arguments)

        for tab in [Constants.homeTab, Constants.myTripsTab, Constants.newsTab, Constants.giftsTab, Constants.bookTab] {
            openTab(tab, in: app)
            try audit(app)
        }

        app.buttons.matching(NSPredicate(format: "label CONTAINS %@", Constants.tripTitle)).firstMatch.tap()
        XCTAssertTrue(app.buttons[Constants.close].waitForExistence(timeout: Constants.timeout))
        try audit(app)
    }

    @MainActor
    private func audit(_ app: XCUIApplication) throws {
        let screen = app.windows.firstMatch.frame
        let tabBar = app.tabBars.firstMatch
        let readableBottom = tabBar.exists && tabBar.isHittable ? tabBar.frame.minY - Constants.tabBarBlurHeight : screen.maxY
        let tripCards = app.buttons.allElementsBoundByIndex.map(\.frame).filter { $0.height > Constants.tripCardMinHeight }

        try app.performAccessibilityAudit { issue in
            guard let element = issue.element else {
                let isTextInsideAPicture = issue.auditType == .elementDetection
                return isTextInsideAPicture
            }
            let isUnderTheTabBar = element.frame.maxY > readableBottom
            let isCutByTheScreenEdge = element.frame.maxX > screen.maxX
            let isCappedCardText = issue.auditType == .dynamicType && tripCards.contains { $0.intersects(element.frame) }
            return isUnderTheTabBar || isCutByTheScreenEdge || isCappedCardText
        }
    }

    @MainActor
    private func launchedApp(arguments: [String] = []) -> XCUIApplication {
        let app = XCUIApplication()
        app.launchArguments += ["-AppleLanguages", "(en)", "-AppleLocale", "en_US"] + arguments
        app.launch()
        return app
    }

    @MainActor
    private func openTab(_ name: String, in app: XCUIApplication) {
        let tab = app.tabBars.buttons[name]
        XCTAssertTrue(tab.waitForExistence(timeout: Constants.timeout))
        tab.tap()
    }
}
