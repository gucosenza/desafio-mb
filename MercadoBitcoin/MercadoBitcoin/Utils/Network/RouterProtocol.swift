//
//  RouterProtocol.swift
//  MercadoBitcoin
//
//  Created by Gustavo Evangelista on 17/02/26.
//

import Foundation

public protocol RouterProtocol {
    var endpoint: String { get }
    var method: HTTPMethod { get }
    var headers: [String: String]? { get }
    var body: Data? { get }
    var timeoutInterval: TimeInterval? { get }
    var additionalInfo: [String: Any]? { get }
    var queryString: [String: Any]? { get }
}
