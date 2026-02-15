//
//  String+Date.swift .swift
//  MercadoBitcoin
//
//  Created by Gustavo Evangelista on 14/02/26.
//

import Foundation

extension String {
    
    // MARK: - Static Formatters (Performance Safe)
    
    private static let isoFormatter: ISO8601DateFormatter = {
        let formatter = ISO8601DateFormatter()
        formatter.formatOptions = [
            .withInternetDateTime,
            .withFractionalSeconds
        ]
        formatter.timeZone = TimeZone(secondsFromGMT: 0)
        return formatter
    }()
    
    private static let brazilianFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd/MM/yyyy"
        formatter.locale = Locale(identifier: "pt_BR")
        return formatter
    }()
    
    // MARK: - Public API
    
    func toBrazilianDate() -> String {
        guard let date = Self.isoFormatter.date(from: self) else {
            return self
        }
        return Self.brazilianFormatter.string(from: date)
    }
}

