//
//  Coordinator.swift
//  MercadoBitcoin
//
//  Created by Gustavo Evangelista on 13/02/26.
//

import UIKit

protocol Coordinator {
    var rootViewController: UINavigationController { get set }
    func start()
}
