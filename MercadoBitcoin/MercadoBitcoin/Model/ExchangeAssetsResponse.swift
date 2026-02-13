//
//  ExchangeAssetsResponse.swift
//  MercadoBitcoin
//
//  Created by Gustavo Evangelista on 13/02/26.
//

import Foundation

struct ExchangeAssetsResponse: Codable {
    let status: Status
    let data: ExchangeAssetsData
}

struct ExchangeAssetsData: Codable {
    let id: Int
    let name: String
    let assets: [Asset]
}

struct Asset: Codable {
    let id: Int
    let name: String
    let priceUsd: Double?
    
    enum CodingKeys: String, CodingKey {
        case id, name
        case priceUsd = "price_usd"
    }
}
