//
//  Optional.swift
//  MercadoBitcoin
//
//  Created by Gustavo Evangelista on 14/02/26.
//

import Foundation

extension Optional where Wrapped == Double {
    
    func toUSDVolumeText(
        emptyText: String = MBLocalizable.Home.Cell.Volume.empty,
        zeroText: String = MBLocalizable.Home.Cell.Volume.zero
    ) -> String {
        
        guard let value = self else {
            return emptyText
        }
        
        if value == 0 {
            return zeroText
        }
        
        return MBLocalizable.Home.Cell.volume(value.toUSDString())
    }
}

extension Optional where Wrapped == String {
    
    func toBrazilianDateText(
        emptyText: String = MBLocalizable.Home.Cell.Date.empty
    ) -> String {
        
        guard let value = self else {
            return emptyText
        }
        
        return MBLocalizable.Home.Cell.date(value.toBrazilianDate())
    }
}
