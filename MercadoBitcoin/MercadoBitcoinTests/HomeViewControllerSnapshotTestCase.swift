//
//  HomeViewControllerSnapshotTestCase.swift
//  MercadoBitcoinTests
//
//  Created by Gustavo Evangelista on 18/02/26.
//

import XCTest
import SnapshotTesting
@testable import MercadoBitcoin

final class HomeViewControllerSnapshotTests: SnapshotTestCase {
    
    func testHomeViewSnapshot() {
        let vc = HomeViewController(viewModel: HomeViewModelMock())
        
        vc.view.frame = UIScreen.main.bounds
        vc.view.layoutIfNeeded()

        assertSnapshot(
            of: vc,
            as: .image(on: .iPhone13),
            record: false
        )
    }

}
