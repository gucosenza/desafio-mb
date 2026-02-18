//
//  HomeService.swift
//  MercadoBitcoin
//
//  Created by Gustavo Evangelista on 13/02/26.
//

import Foundation

internal protocol HomeServiceProtocol {
    func fetchExchangeList(start: Int, limit: Int, completion: @escaping (Result<ExchangeListResponse, NetworkError>) -> Void)
    func fetchExchangeDetails(ids: [Int], completion: @escaping (Result<[ExchangeDetail], NetworkError>) -> Void)
    func fetchExchangeAssets(id: Int, completion: @escaping (Result<ExchangeAssetsResponse, NetworkError>) -> Void)
}

class HomeService: HomeServiceProtocol {
    
    private let networkService: RequestProvider

    init(networkService: RequestProvider = NetworkRequest()) {
        self.networkService = networkService
    }

    func fetchExchangeList(
        start: Int,
        limit: Int,
        completion: @escaping (Result<ExchangeListResponse, NetworkError>) -> Void
    ) {
        networkService.make(
            request: HomeRouter.exchangeList(start: start, limit: limit)
        ) { result in
            
            switch result {
            case .success(let data):
                do {
                    let model = try JSONDecoder().decode(
                        ExchangeListResponse.self,
                        from: data
                    )
                    completion(.success(model))
                } catch {
                    completion(.failure(.decoding))
                }

            case .failure(let error):
                completion(.failure(error))
            }
        }
    }


    func fetchExchangeDetails(
        ids: [Int],
        completion: @escaping (Result<[ExchangeDetail], NetworkError>) -> Void
    ) {
        guard !ids.isEmpty else {
            completion(.success([]))
            return
        }

        networkService.make(
            request: HomeRouter.exchangeDetails(ids: ids)
        ) { result in
            
            switch result {
            case .success(let data):
                do {
                    let response = try JSONDecoder().decode(
                        ExchangeDetailResponse.self,
                        from: data
                    )
                    let details = Array(response.data.values)
                        .sorted { $0.id < $1.id }

                    completion(.success(details))
                } catch {
                    completion(.failure(.decoding))
                }

            case .failure(let error):
                completion(.failure(error))
            }
        }
    }


    func fetchExchangeAssets(
        id: Int,
        completion: @escaping (Result<ExchangeAssetsResponse, NetworkError>) -> Void
    ) {
        networkService.make(
            request: HomeRouter.exchangeAssets(id: id)
        ) { result in
            
            switch result {
            case .success(let data):
                do {
                    let response = try JSONDecoder().decode(
                        ExchangeAssetsResponse.self,
                        from: data
                    )
                    completion(.success(response))
                } catch {
                    completion(.failure(.decoding))
                }

            case .failure(let error):
                completion(.failure(error))
            }
        }
    }

}
