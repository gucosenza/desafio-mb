//
//  AppCoordinator.swift
//  MercadoBitcoin
//
//  Created by Gustavo Evangelista on 13/02/26.
//

import UIKit

enum CoordinatorAction {
    case details(exchange: ExchangeDetail)
}

protocol MainCoordinatorDelegate: AnyObject {
    func navigation(action: CoordinatorAction)
}

public class AppCoordinator: Coordinator {

    public var rootViewController: UINavigationController

    public required init(rootViewController: UINavigationController) {
        self.rootViewController = rootViewController
    }

    public func start() {
        let viewModel = HomeViewModel(service: HomeService())
        let viewController = HomeViewController(viewModel: viewModel)
        viewController.delegate = self
        rootViewController.pushViewController(viewController, animated: true)
    }

}

extension AppCoordinator: MainCoordinatorDelegate {
    func navigation(action: CoordinatorAction) {
        switch action {
        case let .details(exchange):
            let viewModel = ExchangeDetailViewModel(exchange: exchange, service: HomeService())
            let viewController = ExchangeDetailViewController(viewModel: viewModel)
            rootViewController.pushViewController(viewController, animated: true)
        }
    }
}
