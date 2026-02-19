//
//  SnapshotTestCase.swift
//  MercadoBitcoinTests
//
//  Created by Gustavo Evangelista on 18/02/26.
//

import XCTest
import SnapshotTesting
@testable import MercadoBitcoin

class SnapshotTestCase: XCTestCase {
    
    let recordSnapshots = false
    
    override func setUp() {
        super.setUp()
        withSnapshotTesting(record: .never, diffTool: .none) {  }
    }
    
    func makeExchangeCell(with exchange: ExchangeDetail) -> ExchangeTableViewCell {
        let cell = ExchangeTableViewCell(
            style: .default,
            reuseIdentifier: nil,
            imageLoader: ImageLoaderMock()
        )
        
        cell.frame = CGRect(x: 0, y: 0, width: 375, height: 120)
        cell.configure(with: exchange)
        
        cell.setNeedsLayout()
        cell.layoutIfNeeded()
        
        return cell
    }
    
    func makeAssetCell(with asset: ExchangeAsset) -> AssetTableViewCell {
        let cell = AssetTableViewCell(style: .default, reuseIdentifier: nil)
        
        cell.frame = CGRect(x: 0, y: 0, width: 375, height: 60)
        cell.configure(with: asset)
        
        cell.setNeedsLayout()
        cell.layoutIfNeeded()
        
        return cell
    }
}

