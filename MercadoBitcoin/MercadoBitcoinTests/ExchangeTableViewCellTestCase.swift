//
//  ExchangeTableViewCellTestCase.swift
//  MercadoBitcoinTests
//
//  Created by Gustavo Evangelista on 17/02/26.
//

import XCTest
@testable import MercadoBitcoin

final class ExchangeTableViewCellTestCase: XCTestCase {

    private var sut: ExchangeTableViewCell!

    override func setUp() {
        super.setUp()
        sut = ExchangeTableViewCell(style: .default, reuseIdentifier: "ExchangeCell")
        sut.layoutIfNeeded()
    }

    override func tearDown() {
        sut = nil
        super.tearDown()
    }

    // MARK: - Configure

    func test_configure_setsLabelsCorrectly() {
        let exchange = ExchangeDetail.dummy()

        sut.configure(with: exchange)

        let labels = getLabels()

        XCTAssertEqual(labels.nameLabel?.text, "Binance")
        XCTAssertEqual(labels.volumeLabel?.text, exchange.spotVolumeUsd.toUSDVolumeText())
        XCTAssertEqual(labels.dateLabel?.text, exchange.dateLaunched.toBrazilianDateText())
    }

    // MARK: - Reuse

    func test_prepareForReuse_clearsLabels() {
        let exchange = ExchangeDetail.dummy()
        sut.configure(with: exchange)

        sut.prepareForReuse()

        let labels = getLabels()

        XCTAssertNil(labels.nameLabel?.text)
        XCTAssertNil(labels.volumeLabel?.text)
        XCTAssertNil(labels.dateLabel?.text)
    }

    // MARK: - Accessibility

    func test_accessibility_configuration() {
        sut.configureAccessibility()

        XCTAssertTrue(sut.isAccessibilityElement)
        XCTAssertTrue(sut.accessibilityTraits.contains(.button))
        XCTAssertNotNil(sut.accessibilityElements)
        XCTAssertEqual(sut.accessibilityElements?.count, 3)
    }
    
    private func getLabels() -> (
        nameLabel: UILabel?,
        volumeLabel: UILabel?,
        dateLabel: UILabel?
    ) {
        guard let containerView = sut.contentView.subviews.first else {
            return (nil, nil, nil)
        }

        let labels = containerView.subviews.compactMap { $0 as? UILabel }

        return (
            nameLabel: labels.first,
            volumeLabel: labels.dropFirst().first,
            dateLabel: labels.last
        )
    }
}
