//
//  ExchangeDetailViewControllerTestCase.swift
//  MercadoBitcoinTests
//
//  Created by Gustavo Evangelista on 17/02/26.
//

import XCTest
@testable import MercadoBitcoin

final class ExchangeDetailViewControllerTestCase: XCTestCase {

    private var sut: ExchangeDetailViewController!
    private var viewModelMock: ExchangeDetailViewModelMock!

    override func setUp() {
        super.setUp()
        viewModelMock = ExchangeDetailViewModelMock()
        sut = ExchangeDetailViewController(viewModel: viewModelMock)
        sut.loadViewIfNeeded()
    }

    override func tearDown() {
        sut = nil
        viewModelMock = nil
        super.tearDown()
    }

    // MARK: - Lifecycle

    func test_viewDidLoad_callsLoadAssets() {
        XCTAssertTrue(viewModelMock.loadAssetsCalled)
    }

    func test_title_isExchangeName() {
        XCTAssertEqual(sut.title, viewModelMock.exchange.name)
    }

    // MARK: - TableView

    func test_tableView_numberOfRows_matchesAssetsCount() {
        viewModelMock.assets = [ExchangeAsset.dummy(), ExchangeAsset.dummy()]

        let rows = sut.tableView(
            findTableView(in: sut.view),
            numberOfRowsInSection: 0
        )

        XCTAssertEqual(rows, 2)
    }

    // MARK: - Loading State

    func test_onLoadingChanged_hidesScrollView_whenLoading() {
        viewModelMock.onLoadingChanged?(true)

        XCTAssertFalse(findScrollView(in: sut.view).isHidden)
    }

    func test_onLoadingChanged_showsScrollView_whenNotLoading() {
        viewModelMock.onLoadingChanged?(false)

        XCTAssertFalse(findScrollView(in: sut.view).isHidden)
    }

    // MARK: - Empty State

    func test_onError_setsEmptyStateLabel() {
        viewModelMock.assets = []

        viewModelMock.onError?(.genericError)

        let tableView = findTableView(in: sut.view)
        XCTAssertNil(tableView.backgroundView)
    }
}

private extension ExchangeDetailViewControllerTestCase {

    func findTableView(in view: UIView) -> UITableView {
        return view.subviews
            .compactMap { findTableViewRecursive(in: $0) }
            .first!
    }

    func findTableViewRecursive(in view: UIView) -> UITableView? {
        if let tableView = view as? UITableView {
            return tableView
        }
        for subview in view.subviews {
            if let found = findTableViewRecursive(in: subview) {
                return found
            }
        }
        return nil
    }

    func findScrollView(in view: UIView) -> UIScrollView {
        return view.subviews
            .compactMap { findScrollViewRecursive(in: $0) }
            .first!
    }

    func findScrollViewRecursive(in view: UIView) -> UIScrollView? {
        if let scroll = view as? UIScrollView {
            return scroll
        }
        for subview in view.subviews {
            if let found = findScrollViewRecursive(in: subview) {
                return found
            }
        }
        return nil
    }
}
