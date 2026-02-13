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
        case .exchangeList(let start, let limit):
            var components = URLComponents(string: "https://pro-api.coinmarketcap.com/v1/exchange/map")!
            components.queryItems = [
                URLQueryItem(name: "start", value: "\(start)"),
                URLQueryItem(name: "limit", value: "\(limit)")
            ]
            return components.url?.absoluteString ?? ""
            
        case .exchangeDetails(let ids):
            let idsString = ids.map { String($0) }.joined(separator: ",")
            var components = URLComponents(string: "https://pro-api.coinmarketcap.com/v1/exchange/info")!
            components.queryItems = [
                URLQueryItem(name: "id", value: idsString)
            ]
            return components.url?.absoluteString ?? ""
            
        case .exchangeAssets(let id):
            var components = URLComponents(string: "https://pro-api.coinmarketcap.com/v1/exchange/assets")!
            components.queryItems = [
                URLQueryItem(name: "id", value: "\(id)")
            ]
            return components.url?.absoluteString ?? ""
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
        return 30.0
    }

    var additionalInfo: [String: Any]? {
        return nil
    }
}
