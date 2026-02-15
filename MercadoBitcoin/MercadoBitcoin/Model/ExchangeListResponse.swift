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
    let firstHistoricalData: String?
    let lastHistoricalData: String?
    let isActive: Int?
    let isListed: Int?
    let isRedistributable: Int?
    
    enum CodingKeys: String, CodingKey {
        case id
        case name
        case slug
        case firstHistoricalData = "first_historical_data"
        case lastHistoricalData = "last_historical_data"
        case isActive = "is_active"
        case isListed = "is_listed"
        case isRedistributable = "is_redistributable"
    }
}

