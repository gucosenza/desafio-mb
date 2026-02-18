//
//  CoordinatorSpy.swift
//  MercadoBitcoinTests
//
//  Created by Gustavo Evangelista on 17/02/26.
//

import Foundation
@testable import MercadoBitcoin

final class CoordinatorSpy: MainCoordinatorDelegate {

    var receivedAction: CoordinatorAction?

    func navigation(action: CoordinatorAction) {
        receivedAction = action
    }
}
