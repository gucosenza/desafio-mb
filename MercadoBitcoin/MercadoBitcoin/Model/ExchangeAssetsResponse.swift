//
//  ExchangeAssetsResponse.swift
//  MercadoBitcoin
//
//  Created by Gustavo Evangelista on 13/02/26.
//

import Foundation

struct ExchangeAssetsResponse: Codable {
    let status: Status
    let data: [ExchangeAsset]
}

// MARK: - Asset principal

struct ExchangeAsset: Codable {
    let walletAddress: String
    let balance: Double
    let platform: Platform
    let currency: Currency
    
    enum CodingKeys: String, CodingKey {
        case walletAddress = "wallet_address"
        case balance
        case platform
        case currency
    }
}

// MARK: - Platform

struct Platform: Codable {
    let cryptoId: Int
    let symbol: String
    let name: String
    
    enum CodingKeys: String, CodingKey {
        case cryptoId = "crypto_id"
        case symbol
        case name
    }
}

// MARK: - Currency

struct Currency: Codable {
    let cryptoId: Int
    let priceUsd: Double
    let symbol: String
    let name: String
    
    enum CodingKeys: String, CodingKey {
        case cryptoId = "crypto_id"
        case priceUsd = "price_usd"
        case symbol
        case name
    }
}
