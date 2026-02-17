//
//  ExchangeTableViewCell.swift
//  MercadoBitcoin
//
//  Created by Gustavo Evangelista on 13/02/26.
//

import UIKit

class ExchangeTableViewCell: UITableViewCell {
    // MARK: - UI Components
    private let logoImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.contentMode = .scaleAspectFit
        imageView.clipsToBounds = true
        imageView.layer.cornerRadius = 8
        imageView.backgroundColor = .tertiarySystemBackground
        return imageView
    }()

    private let nameLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 18, weight: .semibold)
        label.textColor = .label
        label.numberOfLines = 2
        return label
    }()

    private let volumeLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 14, weight: .medium)
        label.textColor = .systemBlue
        return label
    }()

    private let dateLaunchedLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 12, weight: .regular)
        label.textColor = .secondaryLabel
        return label
    }()

    private let containerView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = .secondarySystemBackground
        view.layer.cornerRadius = 12
        return view
    }()

    // MARK: - Initialization
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupViews()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Configuration
    func configure(with exchange: ExchangeDetail) {
        nameLabel.text = exchange.name
        volumeLabel.text = exchange.spotVolumeUsd.toUSDVolumeText()
        dateLaunchedLabel.text = exchange.dateLaunched.toBrazilianDateText()
        loadLogo(from: exchange.logo)
    }

    // MARK: - Helper Methods
    private func loadLogo(from urlString: String?) {
        guard let urlString,
              let url = URL(string: urlString) else {
            logoImageView.image = UIImage(systemName: "photo")
            logoImageView.tintColor = .secondaryLabel
            return
        }

        logoImageView.image = nil

        URLSession.shared.dataTask(with: url) { [weak self] data, _, _ in
            guard let self,
                  let data,
                  let image = UIImage(data: data) else {
                DispatchQueue.main.async {
                    self?.logoImageView.image = UIImage(systemName: "photo")
                    self?.logoImageView.tintColor = .secondaryLabel
                }
                return
            }

            DispatchQueue.main.async {
                self.logoImageView.image = image
            }
        }.resume()
    }

    // MARK: - Reuse
    override func prepareForReuse() {
        super.prepareForReuse()
        logoImageView.image = nil
        nameLabel.text = nil
        volumeLabel.text = nil
        dateLaunchedLabel.text = nil
    }
}

extension ExchangeTableViewCell: CodeView {
    internal func render() {
        backgroundColor = .clear
        selectionStyle = .default
    }

    internal func buildViewHierarchy() {
        contentView.addSubview(containerView)
        containerView.addSubview(logoImageView)
        containerView.addSubview(nameLabel)
        containerView.addSubview(volumeLabel)
        containerView.addSubview(dateLaunchedLabel)
    }

    internal func setupConstraints() {
        NSLayoutConstraint.activate([
            containerView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            containerView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            containerView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            containerView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8),

            logoImageView.topAnchor.constraint(equalTo: containerView.topAnchor, constant: 12),
            logoImageView.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 12),
            logoImageView.widthAnchor.constraint(equalToConstant: 60),
            logoImageView.heightAnchor.constraint(equalToConstant: 60),

            nameLabel.topAnchor.constraint(equalTo: containerView.topAnchor, constant: 12),
            nameLabel.leadingAnchor.constraint(equalTo: logoImageView.trailingAnchor, constant: 12),
            nameLabel.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -12),

            volumeLabel.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: 8),
            volumeLabel.leadingAnchor.constraint(equalTo: logoImageView.trailingAnchor, constant: 12),
            volumeLabel.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -12),

            dateLaunchedLabel.topAnchor.constraint(equalTo: volumeLabel.bottomAnchor, constant: 6),
            dateLaunchedLabel.leadingAnchor.constraint(equalTo: logoImageView.trailingAnchor, constant: 12),
            dateLaunchedLabel.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -12),
            dateLaunchedLabel.bottomAnchor.constraint(equalTo: containerView.bottomAnchor, constant: -12)
        ])
    }

    internal func configureAccessibility() {
        isAccessibilityElement = true
        accessibilityTraits = [.button]
        containerView.isAccessibilityElement = false
        logoImageView.isAccessibilityElement = false
        accessibilityElements = [nameLabel, volumeLabel, dateLaunchedLabel]
    }
}
