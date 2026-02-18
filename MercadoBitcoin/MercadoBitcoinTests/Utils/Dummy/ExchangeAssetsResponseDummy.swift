//
//  ExchangeAssetsResponseDummy.swift
//  MercadoBitcoinTests
//
//  Created by Gustavo Evangelista on 17/02/26.
//

import Foundation
@testable import MercadoBitcoin

extension ExchangeAssetsResponse {
    
    static func dummy() -> ExchangeAssetsResponse {
        return ExchangeAssetsResponse(
            status: Status(
                timestamp: "", errorCode: 300, errorMessage: "", elapsed: 0, creditCount: 0
            ),
            data: [
                ExchangeAsset.dummy()
            ]
        )
    }
    
    internal static func dummyData() -> Data? {
        let exchange = dummy()
        let encoder = JSONEncoder()
        return try? encoder.encode(exchange)
    }
}
