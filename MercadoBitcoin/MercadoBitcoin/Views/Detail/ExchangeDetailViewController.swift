//
//  ExchangeDetailViewController.swift
//  MercadoBitcoin
//
//  Created by Gustavo Evangelista on 13/02/26.
//

import UIKit

class ExchangeDetailViewController: UIViewController {
    // MARK: - Properties
    private let viewModel: ExchangeDetailViewModelProtocol
    private var tableViewHeightConstraint: NSLayoutConstraint?

    // MARK: - UI Components
    private lazy var scrollView: UIScrollView = {
        let scrollView = UIScrollView()
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        scrollView.showsVerticalScrollIndicator = true
        return scrollView
    }()

    private lazy var contentView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    private lazy var logoImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.contentMode = .scaleAspectFit
        imageView.clipsToBounds = true
        imageView.layer.cornerRadius = 12
        imageView.backgroundColor = .tertiarySystemBackground
        return imageView
    }()

    private lazy var nameLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 24, weight: .bold)
        label.textColor = .label
        label.numberOfLines = 0
        return label
    }()

    private lazy var idLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 14, weight: .regular)
        label.textColor = .secondaryLabel
        return label
    }()

    private lazy var descriptionLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 16, weight: .regular)
        label.textColor = .label
        label.numberOfLines = 0
        return label
    }()
    
    private lazy var websiteStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .vertical
        stackView.distribution = .fillEqually
        stackView.spacing = 10
        return stackView
    }()

    private lazy var feesStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .horizontal
        stackView.distribution = .fillEqually
        stackView.spacing = 16
        return stackView
    }()

    private lazy var makerFeeLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 14, weight: .medium)
        label.textColor = .label
        label.textAlignment = .center
        return label
    }()

    private lazy var takerFeeLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 14, weight: .medium)
        label.textColor = .label
        label.textAlignment = .center
        return label
    }()

    private lazy var dateLaunchedLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 14, weight: .regular)
        label.textColor = .secondaryLabel
        return label
    }()

    private lazy var assetsTitleLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = MBLocalizable.Detail.Coin.title
        label.font = .systemFont(ofSize: 20, weight: .bold)
        label.textColor = .label
        return label
    }()

    private lazy var tableView: UITableView = {
        let tableView = UITableView(frame: .zero, style: .plain)
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(AssetTableViewCell.self, forCellReuseIdentifier: "AssetCell")
        tableView.separatorStyle = .none
        tableView.isScrollEnabled = false
        tableView.backgroundColor = .systemBackground
        return tableView
    }()

    private var loadingView = LoadingView(.detail)

    // MARK: - Initialization
    init(viewModel: ExchangeDetailViewModelProtocol) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setupViews()
        setupBindings()
        configureExchangeDetails()
        viewModel.loadAssets()
    }

    private func setupBindings() {
        viewModel.onAssetsUpdated = { [weak self] in
            DispatchQueue.main.async {
                self?.tableView.reloadData()
                self?.updateEmptyState(MBLocalizable.Detail.Coin.List.empty)
                self?.updateTableViewHeight()
            }
        }

        viewModel.onLoadingChanged = { [weak self] isLoading in
            DispatchQueue.main.async {
                self?.showLoading(isLoading)
            }
        }

        viewModel.onError = { [weak self] error in
            DispatchQueue.main.async {
                self?.updateEmptyState(MBLocalizable.Error.coins)
                self?.updateTableViewHeight()
            }
        }
    }

    private func configureExchangeDetails() {
        let exchange = viewModel.exchange

        nameLabel.text = exchange.name
        idLabel.text = MBLocalizable.Detail.id(exchange.id)

        if let description = exchange.description, !description.isEmpty {
            descriptionLabel.text = description
            descriptionLabel.isHidden = false
        } else {
            descriptionLabel.text = MBLocalizable.Detail.Description.empty
            descriptionLabel.textColor = .secondaryLabel
        }

        if let urls = exchange.urls,
           !urls.website.isEmpty {
            createWebsiteStack(urls.website)
            websiteStackView.isHidden = false
        } else {
            websiteStackView.isHidden = true
        }

        makerFeeLabel.text = exchange.makerFee.toMakerFeeText()
        takerFeeLabel.text = exchange.takerFee.toTakerFeeText()
        dateLaunchedLabel.text = exchange.dateLaunched.toBrazilianDateText()
        loadLogo(from: exchange.logo)
    }
    
    func createWebsiteStack(_ urls: [String]) {
        urls.forEach { url in
            let label = UILabel()
            label.translatesAutoresizingMaskIntoConstraints = false
            label.font = .systemFont(ofSize: 14, weight: .medium)
            label.textColor = .systemBlue
            label.numberOfLines = 0
            label.isUserInteractionEnabled = true
            label.text = url
            
            let tapGesture = UITapGestureRecognizer(target: self, action: #selector(websiteTapped(_:)))
            label.addGestureRecognizer(tapGesture)
            
            websiteStackView.addArrangedSubview(label)
        }
    }
    
    @objc private func websiteTapped(_ gesture: UITapGestureRecognizer) {
        guard
            let label = gesture.view as? UILabel,
            let urlString = label.text,
            let url = URL(string: urlString)
        else { return }

        UIApplication.shared.open(url)
    }

    private func loadLogo(from urlString: String?) {
        guard let urlString,
              let url = URL(string: urlString)
        else {
            logoImageView.image = UIImage(systemName: "photo")
            logoImageView.tintColor = .secondaryLabel
            return
        }

        URLSession.shared.dataTask(with: url) { [weak self] data, _, _ in
            guard let self,
                  let data,
                  let image = UIImage(data: data)
            else {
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

    private func updateTableViewHeight() {
        let height = viewModel.assets.isEmpty ? 60 : CGFloat(viewModel.assets.count * 60)
        tableViewHeightConstraint?.constant = height
        view.layoutIfNeeded()
    }

    private func showLoading(_ show: Bool) {
        loadingView.isHidden = !show
        scrollView.isHidden = show
    }

    private func updateEmptyState(_ text: String) {
        if viewModel.assets.isEmpty {
            let label = UILabel()
            label.text = text
            label.textAlignment = .center
            label.textColor = .black
            label.font = .systemFont(ofSize: 16, weight: .medium)
            label.numberOfLines = 0

            tableView.backgroundView = label
        } else {
            tableView.backgroundView = nil
        }
    }
}

extension ExchangeDetailViewController: CodeView {
    func render() {
        title = viewModel.exchange.name
        view.backgroundColor = .systemBackground
    }

    func buildViewHierarchy() {
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        contentView.addSubview(logoImageView)
        contentView.addSubview(nameLabel)
        contentView.addSubview(idLabel)
        contentView.addSubview(descriptionLabel)
        contentView.addSubview(websiteStackView)
        contentView.addSubview(feesStackView)
        contentView.addSubview(dateLaunchedLabel)
        contentView.addSubview(assetsTitleLabel)
        contentView.addSubview(tableView)
        view.addSubview(loadingView)

        feesStackView.addArrangedSubview(makerFeeLabel)
        feesStackView.addArrangedSubview(takerFeeLabel)
    }

    func setupConstraints() {
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor),

            logoImageView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 20),
            logoImageView.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            logoImageView.widthAnchor.constraint(equalToConstant: 100),
            logoImageView.heightAnchor.constraint(equalToConstant: 100),

            nameLabel.topAnchor.constraint(equalTo: logoImageView.bottomAnchor, constant: 16),
            nameLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            nameLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),

            idLabel.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: 4),
            idLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            idLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),

            descriptionLabel.topAnchor.constraint(equalTo: idLabel.bottomAnchor, constant: 16),
            descriptionLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            descriptionLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),

            websiteStackView.topAnchor.constraint(equalTo: descriptionLabel.bottomAnchor, constant: 12),
            websiteStackView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            websiteStackView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),

            feesStackView.topAnchor.constraint(equalTo: websiteStackView.bottomAnchor, constant: 16),
            feesStackView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            feesStackView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),

            dateLaunchedLabel.topAnchor.constraint(equalTo: feesStackView.bottomAnchor, constant: 16),
            dateLaunchedLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            dateLaunchedLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),

            assetsTitleLabel.topAnchor.constraint(equalTo: dateLaunchedLabel.bottomAnchor, constant: 24),
            assetsTitleLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            assetsTitleLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),

            tableView.topAnchor.constraint(equalTo: assetsTitleLabel.bottomAnchor, constant: 12),
            tableView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -20),

            loadingView.topAnchor.constraint(equalTo: view.topAnchor),
            loadingView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            loadingView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            loadingView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])

        tableViewHeightConstraint = tableView.heightAnchor.constraint(equalToConstant: 0)
        tableViewHeightConstraint?.isActive = true
    }

    func configureAccessibility() {
        scrollView.isAccessibilityElement = false
        contentView.isAccessibilityElement = false
        logoImageView.isAccessibilityElement = false
        tableView.isAccessibilityElement = false
        loadingView.isAccessibilityElement = false
        
        assetsTitleLabel.accessibilityTraits = .header
    }

    func setupAdditionalConfiguration() { }
}

// MARK: - UITableViewDataSource
extension ExchangeDetailViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        viewModel.assets.count
    }

    // swiftlint:disable force_cast
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "AssetCell", for: indexPath) as! AssetTableViewCell
        cell.configure(with: viewModel.assets[indexPath.row])
        return cell
    }
    // swiftlint:enable force_cast
}

// MARK: - UITableViewDelegate
extension ExchangeDetailViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        60
    }
}
