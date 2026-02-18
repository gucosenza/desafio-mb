//
//  ExchangeDetailResponseDummy.swift
//  MercadoBitcoinTests
//
//  Created by Gustavo Evangelista on 17/02/26.
//

import Foundation
@testable import MercadoBitcoin

extension ExchangeDetailResponse {
    static func dummy(id: String) -> ExchangeDetailResponse {
        ExchangeDetailResponse(
            status: Status.dummy(),
            data: [id : ExchangeDetail.dummy()]
        )
    }
    
    internal static func dummyData(id: String) -> Data? {
        let exchange = dummy(id: id)
        let encoder = JSONEncoder()
        return try? encoder.encode(exchange)
    }
}
