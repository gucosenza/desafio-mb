//
//  HomeServiceMock.swift
//  MercadoBitcoinTests
//
//  Created by Gustavo Evangelista on 17/02/26.
//

import Foundation
@testable import MercadoBitcoin

final class HomeServiceMock: HomeServiceProtocol {

    var fetchExchangeListResult: Result<ExchangeListResponse, NetworkError>?
    var fetchExchangeDetailsResult: Result<[ExchangeDetail], NetworkError>?
    var assetsResult: Result<ExchangeAssetsResponse, NetworkError>?
    
    var fetchListCalled = false
    var fetchDetailsCalled = false
    var fetchAssetsCalled = false
    
    var fetchAssetsCallCount = 0

    func fetchExchangeList(start: Int,
                           limit: Int,
                           completion: @escaping (Result<ExchangeListResponse, NetworkError>) -> Void) {
        fetchListCalled = true
        if let result = fetchExchangeListResult {
            completion(result)
        }
    }

    func fetchExchangeDetails(ids: [Int],
                              completion: @escaping (Result<[ExchangeDetail], NetworkError>) -> Void) {
        fetchDetailsCalled = true
        if let result = fetchExchangeDetailsResult {
            completion(result)
        }
    }

    func fetchExchangeAssets(id: Int,
                             completion: @escaping (Result<ExchangeAssetsResponse, NetworkError>) -> Void) {
        fetchAssetsCalled = true
        fetchAssetsCallCount += 1

        if let result = assetsResult {
            completion(result)
        }
    }

}
