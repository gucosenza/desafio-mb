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
        return .GET
    }

    var endpoint: String {
        switch self {
        case .exchangeList(_, _):
            return "https://pro-api.coinmarketcap.com/v1/exchange/map"
            
        case .exchangeDetails(_):
            return "https://pro-api.coinmarketcap.com/v1/exchange/info"
            
        case .exchangeAssets(_):
            return "https://pro-api.coinmarketcap.com/v1/exchange/assets"
        }
    }

    var headers: [String: String]? {
        return [
            "X-CMC_PRO_API_KEY": "f64d7355458245a4be50f21056ac1d5f",
            "Accept": "application/json"
        ]
    }

    var body: Data? {
        return nil
    }

    var timeoutInterval: TimeInterval? {
        return 10.0
    }

    var additionalInfo: [String: Any]? {
        return nil
    }
    
    var queryString: [String : Any]? {
        switch self {
        case let .exchangeList(start,limit):
            return [
                "start": start,
                "limit" :limit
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
