//
//  HomeViewModelMock.swift
//  MercadoBitcoinTests
//
//  Created by Gustavo Evangelista on 17/02/26.
//

import Foundation
@testable import MercadoBitcoin

final class HomeViewModelMock: HomeViewModelProtocol {

    var exchanges: [ExchangeDetail] = []
    var hasMoreData: Bool = false
    var isLoading: Bool = false

    var onExchangesUpdated: (() -> Void)?
    var onLoadingChanged: ((LoadingState) -> Void)?
    var onError: ((NetworkError) -> Void)?

    var loadInitialDataCalled = false
    var loadMoreExchangesCalled = false

    func loadInitialData() {
        loadInitialDataCalled = true
    }

    func loadMoreExchanges() {
        loadMoreExchangesCalled = true
    }
}
