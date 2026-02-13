//
//  ExchangeListResponse.swift
//  MercadoBitcoin
//
//  Created by Gustavo Evangelista on 13/02/26.
//

import Foundation

struct ExchangeListResponse: Codable {
    let status: Status
    let data: [ExchangeListItem]
}

struct ExchangeListItem: Codable {
    let id: Int
    let name: String
    let slug: String
}
