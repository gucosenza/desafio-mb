//
//  ExchangeDetailResponse.swift
//  MercadoBitcoin
//
//  Created by Gustavo Evangelista on 13/02/26.
//

import Foundation

struct ExchangeDetailResponse: Codable {
    let status: Status
    let data: [String: ExchangeDetail]
}

struct ExchangeDetail: Codable {
    let id: Int
    let name: String
    let slug: String
    let description: String?
    let dateLaunched: String?
    let logo: String?
    let website: String?
    let countries: [String]?
    let fiats: [String]?
    let type: String?
    let makerFee: Double?
    let takerFee: Double?
    let weeklyVisits: Int?
    let spotVolumeUsd: Double?
    let spotVolumeLastUpdated: String?
    
    enum CodingKeys: String, CodingKey {
        case id, name, slug, description, logo, website, countries, fiats, type
        case dateLaunched = "date_launched"
        case makerFee = "maker_fee"
        case takerFee = "taker_fee"
        case weeklyVisits = "weekly_visits"
        case spotVolumeUsd = "spot_volume_usd"
        case spotVolumeLastUpdated = "spot_volume_last_updated"
    }
}
