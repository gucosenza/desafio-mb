//
//  StatusDummy.swift
//  MercadoBitcoinTests
//
//  Created by Gustavo Evangelista on 17/02/26.
//

import Foundation
@testable import MercadoBitcoin

extension Status {
    
    static func dummy() -> Status {
        return Status(timestamp: "", errorCode: 0, errorMessage: "", elapsed: 0, creditCount: 0)
    }
}
