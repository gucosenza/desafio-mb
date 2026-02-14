//
//  CodeView.swift
//  MercadoBitcoin
//
//  Created by Gustavo Evangelista on 12/02/26.
//

import Foundation

protocol CodeView {
    func render()
    func buildViewHierarchy()
    func setupConstraints()
    func setupAdditionalConfiguration()
    func configureAccessibility()
    func setupViews()
}

extension CodeView {
    func setupViews() {
        render()
        buildViewHierarchy()
        setupConstraints()
        setupAdditionalConfiguration()
        configureAccessibility()
    }

    func setupAdditionalConfiguration() { }
}

