//
//  ExchangeDetailViewModelMock.swift
//  MercadoBitcoinTests
//
//  Created by Gustavo Evangelista on 17/02/26.
//

import Foundation
@testable import MercadoBitcoin

final class ExchangeDetailViewModelMock: ExchangeDetailViewModelProtocol {

    var exchange: ExchangeDetail = ExchangeDetail.dummy()
    var assets: [ExchangeAsset] = []
    var isLoading: Bool = false

    var onAssetsUpdated: (() -> Void)?
    var onLoadingChanged: ((Bool) -> Void)?
    var onError: ((NetworkError) -> Void)?

    var loadAssetsCalled = false

    func loadAssets() {
        loadAssetsCalled = true
    }
}
