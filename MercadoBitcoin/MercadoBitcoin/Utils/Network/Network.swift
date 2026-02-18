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
    public func make(
        request: RouterProtocol,
        completion: @escaping (NetworkResult<Data>) -> Void
    ) {
        if validateConnection() != nil {
            completion(.failure(.noInternetConnection))
            return
        }

        guard let url = buildURL(from: request) else {
            completion(.failure(.invalidURL))
            return
        }

        let urlRequest = buildURLRequest(from: request, url: url)

        execute(urlRequest, completion: completion)
    }

    private func buildURL(from request: RouterProtocol) -> URL? {
        guard var components = URLComponents(string: request.endpoint) else {
            return nil
        }

        if let queryString = request.queryString {
            components.queryItems = queryString.flatMap { key, value in
                buildQueryItems(key: key, value: value)
            }
        }

        return components.url
    }

    private func buildURLRequest(
        from request: RouterProtocol,
        url: URL
    ) -> URLRequest {
        var urlRequest = URLRequest(
            url: url,
            timeoutInterval: request.timeoutInterval ?? 10.0
        )

        urlRequest.httpMethod = request.method.rawValue
        urlRequest.httpBody = request.body

        request.headers?.forEach {
            urlRequest.setValue($0.value, forHTTPHeaderField: $0.key)
        }

        return urlRequest
    }

    private func execute(
        _ request: URLRequest,
        completion: @escaping (NetworkResult<Data>) -> Void
    ) {
        URLSession.shared.dataTask(with: request) { data, response, error in
            if let networkError = self.mapURLError(error) {
                completion(.failure(networkError))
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

            completion(self.mapHTTPResponse(httpResponse, data: data))
        }
        .resume()
    }

    private func mapURLError(_ error: Error?) -> NetworkError? {
        guard let urlError = error as? URLError else { return nil }

        switch urlError.code {
        case .notConnectedToInternet,
             .networkConnectionLost,
             .cannotFindHost,
             .cannotConnectToHost:
            return .noInternetConnection

        case .timedOut:
            return .genericError

        default:
            return .genericError
        }
    }

    private func mapHTTPResponse(
        _ response: HTTPURLResponse,
        data: Data
    ) -> NetworkResult<Data> {
        if (200...299).contains(response.statusCode) {
            return .success(data)
        } else {
            return .failure(.httpError(errorCode: response.statusCode))
        }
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
        NetworkMonitor.shared.isConnected ? nil : .noInternetConnection
    }
}
