//
//  HomeViewControllerTestCase.swift
//  MercadoBitcoinTests
//
//  Created by Gustavo Evangelista on 17/02/26.
//

import XCTest
@testable import MercadoBitcoin

final class HomeViewControllerTestCase: XCTestCase {

    var sut: HomeViewController!
    var viewModel: HomeViewModelMock!
    var coordinatorSpy: CoordinatorSpy!

    override func setUp() {
        super.setUp()
        viewModel = HomeViewModelMock()
        sut = HomeViewController(viewModel: viewModel)
        coordinatorSpy = CoordinatorSpy()
        sut.delegate = coordinatorSpy

        sut.loadViewIfNeeded()
    }

    override func tearDown() {
        sut = nil
        viewModel = nil
        coordinatorSpy = nil
        super.tearDown()
    }
    
    func test_viewDidLoad_shouldCallLoadInitialData() {
        XCTAssertTrue(viewModel.loadInitialDataCalled)
    }

    func test_onExchangesUpdated_shouldReloadTable() {
        viewModel.exchanges = [ExchangeDetail.dummy()]
        
        viewModel.onExchangesUpdated?()

        XCTAssertEqual(sut.tableView(sut.view.subviews.compactMap { $0 as? UITableView }.first!, numberOfRowsInSection: 0), 1)
    }

    func test_willDisplay_shouldCallLoadMoreExchanges_whenNearEnd() {
        viewModel.exchanges = Array(repeating: ExchangeDetail.dummy(), count: 10)
        viewModel.hasMoreData = true
        viewModel.isLoading = false

        let indexPath = IndexPath(row: 8, section: 0)

        sut.tableView(UITableView(), willDisplay: UITableViewCell(), forRowAt: indexPath)

        XCTAssertTrue(viewModel.loadMoreExchangesCalled)
    }

    
    func test_didSelectRow_shouldCallCoordinator() {
        let exchange = ExchangeDetail.dummy()
        viewModel.exchanges = [exchange]

        sut.tableView(UITableView(), didSelectRowAt: IndexPath(row: 0, section: 0))

        guard case let .details(receivedExchange)? = coordinatorSpy.receivedAction else {
            XCTFail("Expected details action")
            return
        }

        XCTAssertEqual(receivedExchange.id, exchange.id)
    }
    
}
