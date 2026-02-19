//
//  HomeRouterTestCase.swift
//  MercadoBitcoinTests
//
//  Created by Gustavo Evangelista on 17/02/26.
//

import XCTest
@testable import MercadoBitcoin

final class HomeRouterTestCase: XCTestCase {

    // MARK: - Exchange List

    func test_exchangeList_endpoint_isCorrect() {
        let router = HomeRouter.exchangeList(start: 1, limit: 20)
        XCTAssertEqual(router.endpoint, "https://pro-api.coinmarketcap.com/v1/exchange/map")
    }

    func test_exchangeList_queryString_isCorrect() {
        let router = HomeRouter.exchangeList(start: 5, limit: 50)
        let query = router.queryString
        XCTAssertEqual(query?["start"] as? Int, 5)
        XCTAssertEqual(query?["limit"] as? Int, 50)
    }

    // MARK: - Exchange Details

    func test_exchangeDetails_endpoint_isCorrect() {
        let router = HomeRouter.exchangeDetails(ids: [1, 2, 3])
        XCTAssertEqual(router.endpoint, "https://pro-api.coinmarketcap.com/v1/exchange/info")
    }

    func test_exchangeDetails_queryString_formatsIdsCorrectly() {
        let router = HomeRouter.exchangeDetails(ids: [10, 20, 30])
        let query = router.queryString
        let idString = query?["id"] as? String
        XCTAssertEqual(idString, "10,20,30")
    }

    // MARK: - Exchange Assets

    func test_exchangeAssets_endpoint_isCorrect() {
        let router = HomeRouter.exchangeAssets(id: 99)
        XCTAssertEqual(router.endpoint, "https://pro-api.coinmarketcap.com/v1/exchange/assets")
    }

    func test_exchangeAssets_queryString_isCorrect() {
        let router = HomeRouter.exchangeAssets(id: 99)
        let query = router.queryString
        XCTAssertEqual(query?["id"] as? Int, 99)
    }

    // MARK: - Common Properties

    func test_allRoutes_useGETMethod() {
        let routes: [HomeRouter] = [
            .exchangeList(start: 1, limit: 10),
            .exchangeDetails(ids: [1]),
            .exchangeAssets(id: 1)
        ]
        routes.forEach { XCTAssertEqual($0.method, .GET) }
    }

    func test_timeout_isTenSeconds() {
        let router = HomeRouter.exchangeList(start: 1, limit: 10)
        XCTAssertEqual(router.timeoutInterval, 10.0)
    }

    func test_body_isNil() {
        let router = HomeRouter.exchangeList(start: 1, limit: 10)
        XCTAssertNil(router.body)
    }

    func test_additionalInfo_isNil() {
        let router = HomeRouter.exchangeList(start: 1, limit: 10)
        XCTAssertNil(router.additionalInfo)
    }

    func test_headers_containsRequiredKeys() {
        let router = HomeRouter.exchangeList(start: 1, limit: 10)
        let headers = router.headers
        XCTAssertNotNil(headers?["X-CMC_PRO_API_KEY"])
        XCTAssertEqual(headers?["Accept"], "application/json")
    }
}
