//
//  RequestProviderMock.swift
//  MercadoBitcoinTests
//
//  Created by Gustavo Evangelista on 17/02/26.
//

import Foundation
@testable import MercadoBitcoin

final class RequestProviderMock: RequestProvider {

    var result: Result<Data, NetworkError>?

    func make(
        request: RouterProtocol,
        completion: @escaping (Result<Data, NetworkError>) -> Void
    ) {
        guard let result else { return }
        completion(result)
    }
}
