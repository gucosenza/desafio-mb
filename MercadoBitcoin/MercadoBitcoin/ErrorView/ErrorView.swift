//
//  ErrorView.swift
//  MercadoBitcoin
//
//  Created by Gustavo Evangelista on 17/02/26.
//

import UIKit

final class ErrorView: UIView {

    // MARK: - UI

    private let containerView: UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 16
        stack.alignment = .center
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()

    private let messageLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 16, weight: .medium)
        label.textColor = .label
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()

    private let retryButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle(MBLocalizable.Error.tryAgain, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 16, weight: .bold)
        button.backgroundColor = .systemBlue
        button.setTitleColor(.white, for: .normal)
        button.layer.cornerRadius = 8
        button.contentEdgeInsets = UIEdgeInsets(top: 10, left: 20, bottom: 10, right: 20)
        return button
    }()

    // MARK: - Action

    var onRetry: (() -> Void)?

    // MARK: - Init

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupViews()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    @objc private func didTapRetry() {
        onRetry?()
    }

    func configure(with error: NetworkError) {
        messageLabel.text = error == .noInternetConnection
        ? MBLocalizable.Error.conection
        : MBLocalizable.Error.generic
    }
}

extension ErrorView: CodeView {
    func render() {
        backgroundColor = .systemBackground
        retryButton.addTarget(self, action: #selector(didTapRetry), for: .touchUpInside)
    }
    
    func buildViewHierarchy() {
        addSubview(containerView)
        containerView.addArrangedSubview(messageLabel)
        containerView.addArrangedSubview(retryButton)
    }
    
    func setupConstraints() {
        NSLayoutConstraint.activate([
            containerView.centerYAnchor.constraint(equalTo: centerYAnchor),
            containerView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 24),
            containerView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -24)
        ])
    }
    
    func configureAccessibility() { }
    
}
