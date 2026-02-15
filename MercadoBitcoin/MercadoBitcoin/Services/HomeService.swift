//
//  HomeService.swift
//  MercadoBitcoin
//
//  Created by Gustavo Evangelista on 13/02/26.
//

import Foundation

protocol HomeServiceProtocol {
    func fetchExchangeList(start: Int, limit: Int, completion: @escaping (Result<ExchangeListResponse, Error>) -> Void)
    func fetchExchangeDetails(ids: [Int], completion: @escaping (Result<[ExchangeDetail], Error>) -> Void)
    func fetchExchangeAssets(id: Int, completion: @escaping (Result<ExchangeAssetsResponse, Error>) -> Void)
}

class HomeService: HomeServiceProtocol {
    private let networkService: RequestProvider

    init(networkService: RequestProvider = NetworkRequest()) {
        self.networkService = networkService
    }

    func fetchExchangeList(
        start: Int,
        limit: Int,
        completion: @escaping (Result<ExchangeListResponse, Error>) -> Void
    ) {
        networkService.make(request: HomeRouter.exchangeList(start: start, limit: limit)) { result in
            guard let responseData = result.data else {
                completion(
                    .failure(
                        NSError(domain: "",
                                code: 0,
                                userInfo: [NSLocalizedDescriptionKey: "No data found."]
                               )
                    )
                )
                return
            }

            if let error = result.error {
                completion(.failure(error))
                return
            }

            do {
                let model = try JSONDecoder().decode(ExchangeListResponse.self, from: responseData)
                completion(.success(model))
            } catch {
                completion(.failure(error))
            }
        }
    }

    func fetchExchangeDetails(ids: [Int], completion: @escaping (Result<[ExchangeDetail], Error>) -> Void) {
        guard !ids.isEmpty else {
            completion(.success([]))
            return
        }

        networkService.make(request: HomeRouter.exchangeDetails(ids: ids)) { result in
            guard let responseData = result.data else {
                completion(
                    .failure(
                        NSError(domain: "",
                                code: 0,
                                userInfo: [NSLocalizedDescriptionKey: "No data found."]
                               )
                    )
                )
                return
            }

            if let error = result.error {
                completion(.failure(error))
                return
            }

            do {
                let response = try JSONDecoder().decode(ExchangeDetailResponse.self, from: responseData)
                let details = Array(response.data.values).sorted { $0.id < $1.id }
                completion(.success(details))
            } catch {
                completion(.failure(error))
            }
        }
    }

    func fetchExchangeAssets(id: Int, completion: @escaping (Result<ExchangeAssetsResponse, Error>) -> Void) {
        networkService.make(request: HomeRouter.exchangeAssets(id: id)) { result in
            guard let responseData = result.data else {
                completion(
                    .failure(
                        NSError(
                            domain: "",
                            code: 0,
                            userInfo: [NSLocalizedDescriptionKey: "No data found."]
                        )
                    )
                )
                return
            }

            if let error = result.error {
                completion(.failure(error))
                return
            }

            do {
                let response = try JSONDecoder().decode(ExchangeAssetsResponse.self, from: responseData)
                completion(.success(response))
            } catch {
                completion(.failure(error))
            }
        }
    }
}
