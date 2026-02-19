//
//  HomeServiceTestCase.swift
//  MercadoBitcoinTests
//
//  Created by Gustavo Evangelista on 17/02/26.
//

import XCTest
@testable import MercadoBitcoin

final class HomeServiceTestCase: XCTestCase {

    var sut: HomeService!
    var networkMock: RequestProviderMock!

    override func setUp() {
        super.setUp()
        networkMock = RequestProviderMock()
        sut = HomeService(networkService: networkMock)
    }

    override func tearDown() {
        sut = nil
        networkMock = nil
        super.tearDown()
    }
    
    func test_fetchExchangeList_success_shouldReturnModel() {
        guard let data = ExchangeListResponse.dummyData() else {
            return
        }
        networkMock.result = .success(data)

        let expectation = XCTestExpectation(description: "Completion called")

        sut.fetchExchangeList(start: 0, limit: 10) { result in
            switch result {
            case let .success(response):
                XCTAssertEqual(response.data.first?.id, 1)
            case .failure:
                XCTFail("Expected success")
            }
            expectation.fulfill()
        }

        wait(for: [expectation], timeout: 1)
    }

    
    func test_fetchExchangeList_decodingError_shouldReturnFailure() {
        let invalidJSON = Data("invalid".utf8)

        networkMock.result = .success(invalidJSON)

        let expectation = XCTestExpectation(description: "Completion called")

        sut.fetchExchangeList(start: 0, limit: 10) { result in
            switch result {
            case .success:
                XCTFail("Expected failure")
            case let .failure(error):
                XCTAssertEqual(error, .decoding)
            }
            expectation.fulfill()
        }

        wait(for: [expectation], timeout: 1)
    }

    
    func test_fetchExchangeList_networkError_shouldReturnFailure() {
        networkMock.result = .failure(.genericError)

        let expectation = XCTestExpectation(description: "Completion called")

        sut.fetchExchangeList(start: 0, limit: 10) { result in
            switch result {
            case .success:
                XCTFail("Expected failure")
            case let .failure(error):
                XCTAssertEqual(error, .genericError)
            }
            expectation.fulfill()
        }

        wait(for: [expectation], timeout: 1)
    }

    func test_fetchExchangeDetails_emptyIds_shouldReturnEmptyArray() {
        let expectation = XCTestExpectation(description: "Completion called")

        sut.fetchExchangeDetails(ids: []) { result in
            switch result {
            case let .success(details):
                XCTAssertTrue(details.isEmpty)
            case .failure:
                XCTFail("Expected success")
            }
            expectation.fulfill()
        }

        wait(for: [expectation], timeout: 1)
    }

    
    func test_fetchExchangeDetails_success_shouldReturnSortedArray() {
        guard let json = ExchangeDetailResponse.dummyData(id: "1") else { return }

        networkMock.result = .success(json)

        let expectation = XCTestExpectation(description: "Completion called")
        
        sut.fetchExchangeDetails(ids: [1]) { result in
            switch result {
            case let .success(details):
                XCTAssertEqual(details.first?.id, 1)
            case .failure:
                XCTFail("Expected success")
            }
            expectation.fulfill()
        }

        wait(for: [expectation], timeout: 1)
    }

    
    func test_fetchExchangeAssets_success_shouldReturnResponse() {
        guard let json = ExchangeAssetsResponse.dummyData() else { return }

        networkMock.result = .success(json)

        let expectation = XCTestExpectation(description: "Completion called")

        sut.fetchExchangeAssets(id: 1) { result in
            switch result {
            case let .success(response):
                XCTAssertEqual(response.data.first?.currency.name, "Bitcoin")
            case .failure:
                XCTFail("Expected success")
            }
            expectation.fulfill()
        }

        wait(for: [expectation], timeout: 1)
    }
    
}
