//
//  HomeRouter.swift
//  MercadoBitcoin
//
//  Created by Gustavo Evangelista on 13/02/26.
//

import Foundation

internal enum HomeRouter: RouterProtocol {
    case exchangeList(start: Int, limit: Int)
    case exchangeDetails(ids: [Int])
    case exchangeAssets(id: Int)

    var method: HTTPMethod {
        .GET
    }

    var endpoint: String {
        let path = "https://pro-api.coinmarketcap.com"
        switch self {
        case .exchangeList:
            return "\(path)/v1/exchange/map"

        case .exchangeDetails:
            return "\(path)/v1/exchange/info"

        case .exchangeAssets:
            return "\(path)/v1/exchange/assets"
        }
    }

    var headers: [String: String]? {
        [
            "X-CMC_PRO_API_KEY": APIConfig.coinMarketCapKey,
            "Accept": "application/json"
        ]
    }

    var body: Data? {
        nil
    }

    var timeoutInterval: TimeInterval? {
        10.0
    }

    var additionalInfo: [String: Any]? {
        nil
    }

    var queryString: [String: Any]? {
        switch self {
        case let .exchangeList(start, limit):
            return [
                "start": start,
                "limit": limit
            ]

        case .exchangeDetails(let ids):
            let idsString = ids.map { String($0) }.joined(separator: ",")
            return [
                "id": idsString
            ]

        case .exchangeAssets(let id):
            return [
                "id": id
            ]
        }
    }
}

enum APIConfig {
    static var coinMarketCapKey: String {
        guard let key = Bundle.main.object(
            forInfoDictionaryKey: "CMC_API_KEY"
        ) as? String,
        !key.isEmpty,
        key != "PUT_YOUR_KEY_HERE" else {
            fatalError("⚠️ Configure CMC_API_KEY in Secrets.xcconfig")
        }
        return key
    }
}
