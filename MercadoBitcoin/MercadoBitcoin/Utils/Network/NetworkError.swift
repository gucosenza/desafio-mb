//
//  NetworkError.swift
//  MercadoBitcoin
//
//  Created by Gustavo Evangelista on 17/02/26.
//

import UIKit

public enum NetworkError: Error, Equatable {
    case noInternetConnection
    case invalidURL
    case invalidQueryParamsURL
    case invalidResponse
    case emptyResponse
    case httpError(errorCode: Int)
    case decoding
    case genericError
}
