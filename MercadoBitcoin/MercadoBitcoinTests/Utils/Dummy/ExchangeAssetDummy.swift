//
//  ExchangeAssetDummy.swift
//  MercadoBitcoinTests
//
//  Created by Gustavo Evangelista on 17/02/26.
//

import Foundation
@testable import MercadoBitcoin

extension ExchangeAsset {
    
    static func dummy() -> ExchangeAsset {
        ExchangeAsset(
            walletAddress: String(),
            balance: 0.0,
            platform: nil,
            currency: Currency(cryptoId: 1, priceUsd: 50000, symbol: "BT", name: "Bitcoin")
        )
    }
    
}
