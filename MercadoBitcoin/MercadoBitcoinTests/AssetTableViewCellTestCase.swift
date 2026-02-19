//
//  AssetTableViewCellTestCase.swift
//  MercadoBitcoinTests
//
//  Created by Gustavo Evangelista on 17/02/26.
//

import XCTest
@testable import MercadoBitcoin

final class AssetTableViewCellTestCase: XCTestCase {

    private var cell: AssetTableViewCell!

    override func setUp() {
        super.setUp()
        cell = AssetTableViewCell(style: .default, reuseIdentifier: "AssetCell")
    }

    override func tearDown() {
        cell = nil
        super.tearDown()
    }

    // MARK: - Configure

    func test_configure_setsNameAndPriceCorrectly() {
        let mockAsset = ExchangeAsset.dummy()

        cell.configure(with: mockAsset)

        XCTAssertEqual(cell.nameLabel.text, "Bitcoin")
        XCTAssertEqual(cell.priceLabel.text, "$50,000")
    }

    // MARK: - PrepareForReuse

    func test_prepareForReuse_resetsLabels() {
        let mockAsset = ExchangeAsset.dummy()

        cell.configure(with: mockAsset)
        cell.prepareForReuse()

        XCTAssertNil(cell.nameLabel.text)
        XCTAssertNil(cell.priceLabel.text)
        XCTAssertEqual(cell.priceLabel.textColor, .systemGreen)
    }
}
