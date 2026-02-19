//
//  AssetTableViewCellSnapshotTestCase.swift
//  MercadoBitcoinTests
//
//  Created by Gustavo Evangelista on 18/02/26.
//

import XCTest
import SnapshotTesting
@testable import MercadoBitcoin

final class AssetTableViewCellSnapshotTestCase: SnapshotTestCase {

    func test_assetCell() {
            let asset = ExchangeAsset.dummy()

            let cell = makeAssetCell(with: asset)

            assertSnapshot(
                of: cell,
                as: .image(
                    traits: .init(userInterfaceStyle: .light)
                )
            )
        }
    
    func test_assetCell_longName() {
        let asset = ExchangeAsset(walletAddress: nil, balance: nil, platform: nil, currency: Currency(cryptoId: 1, priceUsd: 9999999.99, symbol: "BTC", name: "Bitcoin Extremely Long Cryptocurrency Name"))

        let cell = makeAssetCell(with: asset)

        assertSnapshot(of: cell, as: .image)
    }

}
