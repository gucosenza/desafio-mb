//
//  Network.swift
//  MercadoBitcoin
//
//  Created by Gustavo Evangelista on 12/02/26.
//

import UIKit

public class Response {
    public var response: URLResponse?
    public var data: Data?
    public var error: Error?

    public init(response: URLResponse? = nil, data: Data? = nil, error: Error? = nil) {
        self.response = response
        self.data = data
        self.error = error
    }
}

public enum HTTPMethod: String {
    case POST
    case GET
    case PUT
    case PATCH
    case DELETE
    case OPTIONS
    case HEAD
    case TRACE
    case CONNECT
}

public protocol RouterProtocol {
    var endpoint: String { get }
    var method: HTTPMethod { get }
    var headers: [String: String]? { get }
    var body: Data? { get }
    var timeoutInterval: TimeInterval? { get }
    var additionalInfo: [String: Any]? { get }
    var queryString: [String: Any]? { get }
}

public protocol RequestProvider {
    func make(request: RouterProtocol, completion: @escaping (Response) -> Void)
}

public class NetworkRequest: RequestProvider {
    public func make(request: RouterProtocol, completion: @escaping (Response) -> Void) {
        
        guard var components = URLComponents(string: request.endpoint) else {
            completion(Response(error: networkError("Invalid URL")))
            return
        }
        
        // MARK: - Query Params
        if let queryString = request.queryString {
            components.queryItems = queryString.flatMap { key, value in
                buildQueryItems(key: key, value: value)
            }
        }
        
        guard let url = components.url else {
            completion(Response(error: networkError("Invalid URL with query parameters")))
            return
        }
        
        var urlRequest = URLRequest(
            url: url,
            timeoutInterval: request.timeoutInterval ?? 30.0
        )
        
        urlRequest.httpMethod = request.method.rawValue
        urlRequest.httpBody = request.body
        
        request.headers?.forEach {
            urlRequest.setValue($0.value, forHTTPHeaderField: $0.key)
        }
        
        let task = URLSession.shared.dataTask(with: urlRequest) { data, response, error in
            
            if let error = error {
                completion(Response(error: error))
                return
            }
            
            guard let httpResponse = response as? HTTPURLResponse else {
                completion(Response(error: self.networkError("Invalid response")))
                return
            }
            
            guard let data = data else {
                completion(Response(response: httpResponse,
                                    error: self.networkError("Empty response data")))
                return
            }
            
            if (200...299).contains(httpResponse.statusCode) {
                completion(Response(response: httpResponse, data: data))
            } else {
                completion(Response(
                    response: httpResponse,
                    error: self.networkError("HTTP Error: \(httpResponse.statusCode)",
                                        code: httpResponse.statusCode)
                ))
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
    
    private func networkError(_ message: String, code: Int = -1) -> NSError {
        return NSError(
            domain: "NetworkError",
            code: code,
            userInfo: [NSLocalizedDescriptionKey: message]
        )
    }
}
