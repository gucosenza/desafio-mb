//
//  ExchangeListResponseDummy.swift
//  MercadoBitcoinTests
//
//  Created by Gustavo Evangelista on 17/02/26.
//

import Foundation
@testable import MercadoBitcoin

extension ExchangeListResponse {
    
    internal static func dummy() -> ExchangeListResponse {
        return ExchangeListResponse(
            status: Status.dummy(),
            data: [
                ExchangeListItem(id: 1, name: "Bitcoin", slug: "BTC", firstHistoricalData: String(), lastHistoricalData: String(), isActive: nil, isListed: nil, isRedistributable: nil)
            ]
        )
    }
    
    internal static func dummyData() -> Data? {
        let exchange = dummy()
        let encoder = JSONEncoder()
        return try? encoder.encode(exchange)
    }

}
