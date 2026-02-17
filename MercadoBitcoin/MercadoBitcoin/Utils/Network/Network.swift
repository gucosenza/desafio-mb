//
//  Network.swift
//  MercadoBitcoin
//
//  Created by Gustavo Evangelista on 12/02/26.
//

import UIKit

public typealias NetworkResult<T> = Result<T, NetworkError>

public protocol RequestProvider {
    func make(request: RouterProtocol, completion: @escaping (NetworkResult<Data>) -> Void)
}

public class NetworkRequest: RequestProvider {
    public func make(request: RouterProtocol, completion: @escaping (NetworkResult<Data>) -> Void) {
        if validateConnection() != nil {
            completion(.failure(.noInternetConnection))
            return
        }

        guard var components = URLComponents(string: request.endpoint) else {
            completion(.failure(.invalidURL))
            return
        }

        // MARK: - Query Params
        if let queryString = request.queryString {
            components.queryItems = queryString.flatMap { key, value in
                buildQueryItems(key: key, value: value)
            }
        }

        guard let url = components.url else {
            completion(.failure(.invalidQueryParamsURL))
            return
        }

        var urlRequest = URLRequest(
            url: url,
            timeoutInterval: request.timeoutInterval ?? 10.0
        )

        urlRequest.httpMethod = request.method.rawValue
        urlRequest.httpBody = request.body

        request.headers?.forEach {
            urlRequest.setValue($0.value, forHTTPHeaderField: $0.key)
        }

        let task = URLSession.shared.dataTask(with: urlRequest) { data, response, error in
            if let urlError = error as? URLError {
                switch urlError.code {
                case .notConnectedToInternet,
                     .networkConnectionLost,
                     .cannotFindHost,
                     .cannotConnectToHost:
                    completion(.failure(.noInternetConnection))
                case .timedOut:
                    completion(.failure(.genericError))
                default:
                    completion(.failure(.genericError))
                }
                return
            }

            guard let httpResponse = response as? HTTPURLResponse else {
                completion(.failure(.invalidResponse))
                return
            }

            guard let data else {
                completion(.failure(.emptyResponse))
                return
            }

            if (200...299).contains(httpResponse.statusCode) {
                completion(.success(data))
            } else {
                completion(.failure(.httpError(errorCode: httpResponse.statusCode)))
            }
        }

        task.resume()
    }

    private func buildQueryItems(key: String, value: Any) -> [URLQueryItem] {
        switch value {
        case let string as String:
            return [URLQueryItem(name: key, value: string)]

        case let int as Int:
            return [URLQueryItem(name: key, value: String(int))]

        case let double as Double:
            return [URLQueryItem(name: key, value: String(double))]

        case let bool as Bool:
            return [URLQueryItem(name: key, value: bool ? "true" : "false")]

        case let array as [Any]:
            return array.compactMap {
                URLQueryItem(name: key, value: "\($0)")
            }

        default:
            return []
        }
    }
    
    private func validateConnection() -> NetworkError? {
        return NetworkMonitor.shared.isConnected ? nil : .noInternetConnection
    }

}
