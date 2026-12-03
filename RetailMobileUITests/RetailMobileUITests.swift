//
//  RetailMobileUITests.swift
//  RetailMobileUITests
//
//  Created by Arindam Santra on 03/12/26.
//
import XCTest

final class RetailMobileUITests: XCTestCase {
    @MainActor
    func testAddProductAndCompleteMockCheckout() throws {
        let app = XCUIApplication()
        app.launch()

        app.buttons["add_SKU-001"].tap()
        app.tabBars.buttons["Cart (1)"].tap()
        app.buttons["proceed_to_checkout"].tap()
        app.buttons["place_mock_order"].tap()

        XCTAssertTrue(app.staticTexts["order_confirmed_label"].waitForExistence(timeout: 3))
    }
}
