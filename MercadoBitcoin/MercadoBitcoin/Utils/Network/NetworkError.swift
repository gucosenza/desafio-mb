//
//  NetworkError.swift
//  MercadoBitcoin
//
//  Created by Gustavo Evangelista on 17/02/26.
//

import Foundation

public enum NetworkError: Error {
    case noInternetConnection
    case invalidURL
    case invalidQueryParamsURL
    case invalidResponse
    case emptyResponse
    case httpError(errorCode: Int)
    case decoding
    case genericError
}

