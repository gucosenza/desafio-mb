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
    
    // MARK: - Setup
    private func setupViews() {
        backgroundColor = .clear
        selectionStyle = .none
        
        contentView.addSubview(containerView)
        containerView.addSubview(logoImageView)
        containerView.addSubview(nameLabel)
        containerView.addSubview(volumeLabel)
        containerView.addSubview(dateLaunchedLabel)
        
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
    
    // MARK: - Configuration
    func configure(with exchange: ExchangeDetail) {
        nameLabel.text = exchange.name
        
        // Configurar volume
        if let volume = exchange.spotVolumeUsd {
            let formatter = NumberFormatter()
            formatter.numberStyle = .currency
            formatter.currencyCode = "USD"
            formatter.maximumFractionDigits = 0
            volumeLabel.text = "Volume: \(formatter.string(from: NSNumber(value: volume)) ?? "$0")"
        } else {
            volumeLabel.text = "Volume: N/A"
        }
        
        // Configurar data de lançamento
        if let dateLaunched = exchange.dateLaunched {
            dateLaunchedLabel.text = "Lançado em: \(formatDate(dateLaunched))"
        } else {
            dateLaunchedLabel.text = "Data de lançamento: N/A"
        }
        
        // Carregar logo
        loadLogo(from: exchange.logo)
    }
    
    // MARK: - Helper Methods
    private func loadLogo(from urlString: String?) {
        guard let urlString = urlString,
              let url = URL(string: urlString) else {
            logoImageView.image = UIImage(systemName: "photo")
            logoImageView.tintColor = .secondaryLabel
            return
        }
        
        // Resetar imagem enquanto carrega
        logoImageView.image = nil
        
        // Carregar imagem de forma assíncrona
        URLSession.shared.dataTask(with: url) { [weak self] data, response, error in
            guard let self = self,
                  let data = data,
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
    
    private func formatDate(_ dateString: String) -> String {
        let inputFormatter = DateFormatter()
        inputFormatter.dateFormat = "yyyy-MM-dd"
        
        if let date = inputFormatter.date(from: dateString) {
            let outputFormatter = DateFormatter()
            outputFormatter.dateFormat = "dd/MM/yyyy"
            outputFormatter.locale = Locale(identifier: "pt_BR")
            return outputFormatter.string(from: date)
        }
        
        return dateString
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
