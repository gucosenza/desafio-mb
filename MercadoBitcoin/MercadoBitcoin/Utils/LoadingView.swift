//
//  LoadingView.swift
//  MercadoBitcoin
//
//  Created by Gustavo Evangelista on 13/02/26.
//

import UIKit

enum LoadingScreen {
    case home
    case detail
}

public class LoadingView: UIView {

    private let activityIndicator: UIActivityIndicatorView = {
        let activity = UIActivityIndicatorView(style: .large)
        activity.translatesAutoresizingMaskIntoConstraints = false
        return activity
    }()
    
    private let label: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 16, weight: .medium)
        label.textColor = .secondaryLabel
        label.textAlignment = .center
        return label
    }()
    
    let screenOwner: LoadingScreen
    
    internal init(_ screenOwner: LoadingScreen) {
        self.screenOwner = screenOwner
        super.init(frame: .zero)
        setupViews()
        activityIndicator.startAnimating()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

extension LoadingView: CodeView {
    func render() {
        translatesAutoresizingMaskIntoConstraints = false
        backgroundColor = .systemBackground
        isHidden = true
        
        switch screenOwner {
        case .home:
            label.text = MBLocalizable.Loading.home
        case .detail:
            label.text = MBLocalizable.Loading.detail
        }
        
    }
    
    func buildViewHierarchy() {
        addSubview(activityIndicator)
        addSubview(label)
    }
    
    func setupConstraints() {
        NSLayoutConstraint.activate([
            activityIndicator.centerXAnchor.constraint(equalTo: centerXAnchor),
            activityIndicator.centerYAnchor.constraint(equalTo: centerYAnchor, constant: -20),
            label.topAnchor.constraint(equalTo: activityIndicator.bottomAnchor, constant: 16),
            label.centerXAnchor.constraint(equalTo: centerXAnchor)
        ])
    }
    
    func configureAccessibility() { }
}
