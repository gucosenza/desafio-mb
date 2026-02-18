//
//  ExchangeDetailDummy.swift
//  MercadoBitcoinTests
//
//  Created by Gustavo Evangelista on 17/02/26.
//

import Foundation
@testable import MercadoBitcoin

extension ExchangeDetail {
    
    static func dummy() -> ExchangeDetail {
        return ExchangeDetail(
            id: 1,
            name: "Binance",
            slug: "",
            algorithm: nil,
            description: nil,
            notice: nil,
            logo: nil,
            countries: [],
            fiats: [],
            urls: nil,
            tags: [],
            type: nil,
            porStatus: nil,
            porAuditStatus: nil,
            walletSourceStatus: nil,
            porSwitch: nil,
            alertType: nil,
            alertLink: nil,
            gifLogoTag: nil,
            dateLaunched: "2017-07-14",
            isHidden: nil,
            isRedistributable: nil,
            makerFee: nil,
            takerFee: nil,
            onRampDirectDeposit: nil,
            onRampCardVisaMastercard: nil,
            onRampGoogleApplePay: nil,
            onRampThirdParty: nil,
            onRampP2P: nil,
            offRampDirectWithdrawal: nil,
            offRampP2P: nil,
            spotVolumeUsd: 1000000,
            spotVolumeLastUpdated: nil,
            weeklyVisits: nil
        )
    }
    
    internal static func dummyData() -> Data? {
        let exchange = [dummy()]
        let encoder = JSONEncoder()
        return try? encoder.encode(exchange)
    }
}
