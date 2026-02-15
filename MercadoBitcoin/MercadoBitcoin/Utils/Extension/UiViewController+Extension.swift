//
//  UiViewController+Extension.swift
//  MercadoBitcoin
//
//  Created by Gustavo Evangelista on 14/02/26.
//

import UIKit

extension UIViewController {
    
    internal func showError(_ error: Error) {
        let alert = UIAlertController(
            title: MBLocalizable.Alert.error,
            message: error.localizedDescription,
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: MBLocalizable.Alert.ok, style: .default))
        present(alert, animated: true)
    }
    
}
