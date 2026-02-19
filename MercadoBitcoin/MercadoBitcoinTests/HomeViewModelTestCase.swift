//
//  HomeViewModelTestCase.swift
//  MercadoBitcoinTests
//
//  Created by Gustavo Evangelista on 17/02/26.
//

import XCTest
@testable import MercadoBitcoin

final class HomeViewModelTestCase: XCTestCase {

    private var viewModel: HomeViewModel!
    private var service: HomeServiceMock!

    override func setUp() {
        super.setUp()
        service = HomeServiceMock()
        viewModel = HomeViewModel(service: service)
    }

    override func tearDown() {
        viewModel = nil
        service = nil
        super.tearDown()
    }
    
    func test_loadInitialData_success_setsExchanges() {
        let ids = [1, 2, 3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18, 19,20]

        service.fetchExchangeListResult = .success(
            makeExchangeListResponse(ids: ids)
        )

        service.fetchExchangeDetailsResult = .success(
            makeExchangeDetails(ids: ids)
        )

        let expectation = expectation(description: "Exchanges updated")

        viewModel.onExchangesUpdated = {
            expectation.fulfill()
        }

        viewModel.loadInitialData()

        waitForExpectations(timeout: 1)

        XCTAssertEqual(viewModel.exchanges.count, 20)
        XCTAssertFalse(viewModel.isLoading)
        XCTAssertTrue(viewModel.hasMoreData)
    }

    
    func test_loadInitialData_failure_callsOnError() {

        service.fetchExchangeListResult = .failure(.genericError)

        let expectation = expectation(description: "Error called")

        viewModel.onError = { error in
            XCTAssertEqual(error, .genericError)
            expectation.fulfill()
        }

        viewModel.loadInitialData()

        waitForExpectations(timeout: 1)

        XCTAssertFalse(viewModel.isLoading)
    }

    func test_loadInitialData_failureOnDetails_callsOnError() {

        let ids = [1, 2]

        service.fetchExchangeListResult = .success(
            makeExchangeListResponse(ids: ids)
        )

        service.fetchExchangeDetailsResult = .failure(.invalidResponse)

        let expectation = expectation(description: "Error called")

        viewModel.onError = { error in
            XCTAssertEqual(error, .invalidResponse)
            expectation.fulfill()
        }

        viewModel.loadInitialData()

        waitForExpectations(timeout: 1)
    }

    func test_loadMoreExchanges_appendsData() {

        let firstPageIds = Array(1...20)
        let secondPageIds = Array(21...40)

        // Primeira página
        service.fetchExchangeListResult = .success(
            makeExchangeListResponse(ids: firstPageIds)
        )

        service.fetchExchangeDetailsResult = .success(
            makeExchangeDetails(ids: firstPageIds)
        )

        let firstExpectation = expectation(description: "First page loaded")

        viewModel.onExchangesUpdated = {
            firstExpectation.fulfill()
        }

        viewModel.loadInitialData()
        wait(for: [firstExpectation], timeout: 1)

        // Segunda página
        service.fetchExchangeListResult = .success(
            makeExchangeListResponse(ids: secondPageIds)
        )

        service.fetchExchangeDetailsResult = .success(
            makeExchangeDetails(ids: secondPageIds)
        )

        let secondExpectation = expectation(description: "Second page loaded")

        viewModel.onExchangesUpdated = {
            secondExpectation.fulfill()
        }

        viewModel.loadMoreExchanges()
        wait(for: [secondExpectation], timeout: 1)

        XCTAssertEqual(viewModel.exchanges.count, 40)
    }

    
    func test_loadInitialData_emptyResponse_setsHasMoreDataFalse() {
        service.fetchExchangeListResult = .success(
            makeExchangeListResponse(ids: [])
        )

        viewModel.loadInitialData()

        XCTAssertFalse(viewModel.hasMoreData)
    }
    
    private func makeExchangeListResponse(ids: [Int]) -> ExchangeListResponse {
        let data = ids.map { id in
            ExchangeListItem(id: id, name: String(), slug: String(), firstHistoricalData: String(), lastHistoricalData: String(), isActive: nil, isListed: nil, isRedistributable: nil)
        }
        return ExchangeListResponse(status: Status(timestamp: String(), errorCode: 0, errorMessage: nil, elapsed: 0, creditCount: 0), data: data)
    }

    private func makeExchangeDetails(ids: [Int]) -> [ExchangeDetail] {
        ids.map { _ in
            ExchangeDetail.dummy()
        }
    }

}


