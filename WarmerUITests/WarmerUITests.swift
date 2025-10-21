//
//  WarmerUITests.swift
//  WarmerUITests
//
//  Created by Eugene Stroganoff on 10/20/25.
//

import XCTest

final class LoginUITests: XCTestCase {

    var app: XCUIApplication!

    override func setUp() {
        super.setUp()
        continueAfterFailure = false
        app = XCUIApplication()
    }

    func testSuccessfulLogin() {
        app.launch()

        let email = app.textFields["emailField"]
        let password = app.secureTextFields["passwordField"]
        let loginButton = app.buttons["loginButton"]
        let userProfileTitle = app.staticTexts["userProfileTitle"]

        XCTAssertTrue(email.waitForExistence(timeout: 3))
        XCTAssertTrue(password.waitForExistence(timeout: 3))
        XCTAssertTrue(loginButton.waitForExistence(timeout: 3))

        email.tap()
        email.typeText("*enter test user email here*")

        email.typeText("\n")
        password.typeText("*enter test user password here*")

        loginButton.tap()
        
        XCTAssertTrue(userProfileTitle.waitForExistence(timeout: 5))
    }

    func testValidationWhenFieldsEmpty() {
        app.launchArguments.append("-UITest_Logout") // reset previously stored session
        app.launch()

        let email = app.textFields["emailField"]
        let password = app.secureTextFields["passwordField"]
        let loginButton = app.buttons["loginButton"]
        let userProfileTitle = app.staticTexts["userProfileTitle"]

        XCTAssertTrue(email.waitForExistence(timeout: 3))
        XCTAssertTrue(password.waitForExistence(timeout: 3))
        XCTAssertTrue(loginButton.waitForExistence(timeout: 3))

        loginButton.tap()

        XCTAssertTrue(email.exists)
        XCTAssertTrue(password.exists)
        XCTAssertFalse(userProfileTitle.waitForExistence(timeout: 3))
    }
}
