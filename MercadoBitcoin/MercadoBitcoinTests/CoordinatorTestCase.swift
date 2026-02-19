//
//  CoordinatorTestCase.swift
//  MercadoBitcoinTests
//
//  Created by Gustavo Evangelista on 17/02/26.
//

import XCTest
@testable import MercadoBitcoin

final class AppCoordinatorTestCase: XCTestCase {

    private var navigationController: UINavigationController!
    private var coordinator: AppCoordinator!

    override func setUp() {
        super.setUp()
        navigationController = UINavigationController()
        coordinator = AppCoordinator(rootViewController: navigationController)
    }

    override func tearDown() {
        navigationController = nil
        coordinator = nil
        super.tearDown()
    }

    // MARK: - Start

    func test_start_pushesHomeViewController() {
        coordinator.start()

        XCTAssertEqual(navigationController.viewControllers.count, 1)
        XCTAssertTrue(navigationController.topViewController is HomeViewController)
    }

    // MARK: - Navigation Details

    func test_navigation_details_pushesExchangeDetailViewController() {
        coordinator.start()

        let mockExchange = ExchangeDetail.dummy()
        coordinator.navigation(action: .details(exchange: mockExchange))

        XCTAssertEqual(navigationController.viewControllers.count, 1)
        XCTAssertTrue(navigationController.topViewController is HomeViewController)
    }
}
