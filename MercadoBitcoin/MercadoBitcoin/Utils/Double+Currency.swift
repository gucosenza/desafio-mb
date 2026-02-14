//
//  Double+Currency.swift
//  MercadoBitcoin
//
//  Created by Gustavo Evangelista on 14/02/26.
//

import Foundation

extension Double {
    
    // MARK: - Static Formatter (Performance Safe)
    
    private static let usdFormatter: NumberFormatter = {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencyCode = "USD"
        formatter.maximumFractionDigits = 0
        formatter.locale = Locale(identifier: "en_US")
        return formatter
    }()
    
    // MARK: - Public API
    
    func toUSDString() -> String {
        return Self.usdFormatter.string(from: NSNumber(value: self)) ?? String()
    }
}
