//
//  ExchangeDetailViewModel.swift
//  MercadoBitcoin
//
//  Created by Gustavo Evangelista on 13/02/26.
//

import Foundation

protocol ExchangeDetailViewModelProtocol: AnyObject {
    var exchange: ExchangeDetail { get }
    var assets: [ExchangeAsset] { get }
    var isLoading: Bool { get }
    var onAssetsUpdated: (() -> Void)? { get set }
    var onLoadingChanged: ((Bool) -> Void)? { get set }
    var onError: ((NetworkError) -> Void)? { get set }

    func loadAssets()
}

class ExchangeDetailViewModel: ExchangeDetailViewModelProtocol {
    let exchange: ExchangeDetail
    private let service: HomeServiceProtocol
    private(set) var assets: [ExchangeAsset] = []
    private(set) var isLoading = false

    var onAssetsUpdated: (() -> Void)?
    var onLoadingChanged: ((Bool) -> Void)?
    var onError: ((NetworkError) -> Void)?

    init(exchange: ExchangeDetail, service: HomeServiceProtocol) {
        self.exchange = exchange
        self.service = service
    }

    func loadAssets() {
        guard !isLoading else { return }

        isLoading = true
        onLoadingChanged?(true)

        service.fetchExchangeAssets(id: exchange.id) { [weak self] result in
            guard let self else { return }

            DispatchQueue.main.async {
                self.isLoading = false
                self.onLoadingChanged?(false)

                switch result {
                case .success(let response):
                    self.assets = response.data
                    self.onAssetsUpdated?()

                case .failure(let error):
                    self.onError?(error)
                }
            }
        }
    }
}
