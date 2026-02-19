//
//  ExchangeTableViewCellSnapshotTestCase.swift
//  MercadoBitcoinTests
//
//  Created by Gustavo Evangelista on 18/02/26.
//

import XCTest
import SnapshotTesting
@testable import MercadoBitcoin

final class ExchangeTableViewCellSnapshotTestCase: SnapshotTestCase {
    
    func test_exchangeCell() {
        let exchange = ExchangeDetail.dummy()
        
        let cell = makeExchangeCell(with: exchange)
        
        assertSnapshot(
            of: cell,
            as: .image(
                traits: .init(userInterfaceStyle: .light)
            )
        )
        
    }
}
