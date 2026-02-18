//
//  ExchangeDetailViewModelTestCase.swift
//  MercadoBitcoinTests
//
//  Created by Gustavo Evangelista on 17/02/26.
//

import XCTest
@testable import MercadoBitcoin

final class ExchangeDetailViewModelTestCase: XCTestCase {

    private var sut: ExchangeDetailViewModel!
    private var serviceMock: HomeServiceMock!

    override func setUp() {
        super.setUp()
        serviceMock = HomeServiceMock()
        sut = ExchangeDetailViewModel(
            exchange: ExchangeDetail.dummy(),
            service: serviceMock
        )
    }

    override func tearDown() {
        sut = nil
        serviceMock = nil
        super.tearDown()
    }

    // MARK: - Success

    func test_loadAssets_success_updatesAssetsAndStopsLoading() {
        let expectation = expectation(description: "Assets updated")

        let assets = [ExchangeAsset.dummy()]
        serviceMock.assetsResult = .success(
            ExchangeAssetsResponse(status: Status.dummy(), data: assets)
        )

        sut.onAssetsUpdated = {
            expectation.fulfill()
        }

        sut.loadAssets()

        wait(for: [expectation], timeout: 1)

        XCTAssertEqual(sut.assets.count, 1)
        XCTAssertFalse(sut.isLoading)
    }

    // MARK: - Error

    func test_loadAssets_failure_callsOnError() {
        let expectation = expectation(description: "Error called")

        serviceMock.assetsResult = .failure(.noInternetConnection)

        sut.onError = { error in
            XCTAssertEqual(error, .noInternetConnection)
            expectation.fulfill()
        }

        sut.loadAssets()

        wait(for: [expectation], timeout: 1)

        XCTAssertFalse(sut.isLoading)
        XCTAssertTrue(sut.assets.isEmpty)
    }

    // MARK: - Loading State

    func test_loadAssets_triggersLoadingState() {
        let loadingExpectation = expectation(description: "Loading true")
        let stopLoadingExpectation = expectation(description: "Loading false")

        var loadingStates: [Bool] = []

        serviceMock.assetsResult = .success(
            ExchangeAssetsResponse(status: Status.dummy(), data: [])
        )

        sut.onLoadingChanged = { isLoading in
            loadingStates.append(isLoading)

            if loadingStates.count == 1 {
                loadingExpectation.fulfill()
            }

            if loadingStates.count == 2 {
                stopLoadingExpectation.fulfill()
            }
        }

        sut.loadAssets()

        wait(for: [loadingExpectation, stopLoadingExpectation], timeout: 1)

        XCTAssertEqual(loadingStates, [true, false])
    }

    // MARK: - Prevent Double Request

    func test_loadAssets_whenAlreadyLoading_doesNotCallServiceAgain() {
        serviceMock.assetsResult = .success(
            ExchangeAssetsResponse(status: Status.dummy(), data: [])
        )

        sut.loadAssets()
        sut.loadAssets()
        XCTAssertEqual(serviceMock.fetchAssetsCallCount, 1)
    }
}
