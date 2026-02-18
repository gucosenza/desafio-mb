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
    let algorithm: String?
    let description: String?
    let notice: String?
    let logo: String?
    let countries: [String]
    let fiats: [String]
    let urls: ExchangeURLs?
    let tags: [ExchangeTag]
    let type: String?
    let porStatus: Int?
    let porAuditStatus: Int?
    let walletSourceStatus: Int?
    let porSwitch: String?
    let alertType: Int?
    let alertLink: String?
    let gifLogoTag: Int?
    let dateLaunched: String?
    let isHidden: Int?
    let isRedistributable: Int?
    let makerFee: Double?
    let takerFee: Double?
    let onRampDirectDeposit: String?
    let onRampCardVisaMastercard: String?
    let onRampGoogleApplePay: String?
    let onRampThirdParty: String?
    let onRampP2P: String?
    let offRampDirectWithdrawal: String?
    let offRampP2P: String?
    let spotVolumeUsd: Double?
    let spotVolumeLastUpdated: String?
    let weeklyVisits: Int?

    enum CodingKeys: String, CodingKey {
        case id, name, slug, algorithm, description, notice, logo
        case countries, fiats, urls, tags, type
        case porStatus
        case porAuditStatus
        case walletSourceStatus
        case porSwitch
        case alertType
        case alertLink
        case gifLogoTag
        case dateLaunched = "date_launched"
        case isHidden = "is_hidden"
        case isRedistributable = "is_redistributable"
        case makerFee = "maker_fee"
        case takerFee = "taker_fee"
        case onRampDirectDeposit = "on_ramp_direct_deposit"
        case onRampCardVisaMastercard = "on_ramp_card_visa_mastercard"
        case onRampGoogleApplePay = "on_ramp_google_apple_pay"
        case onRampThirdParty = "on_ramp_third_party"
        case onRampP2P = "on_ramp_p2p"
        case offRampDirectWithdrawal = "off_ramp_direct_withdrawal"
        case offRampP2P = "off_ramp_p2p"
        case spotVolumeUsd = "spot_volume_usd"
        case spotVolumeLastUpdated = "spot_volume_last_updated"
        case weeklyVisits = "weekly_visits"
    }
}

struct ExchangeURLs: Codable {
    let blog: [String]
    let fee: [String]
    let register: [String]
    let twitter: [String]
    let chat: [String]
    let website: [String]
    let actual: [String]
}

struct ExchangeTag: Codable {
    let name: String
    let slug: String
    let group: String
}
