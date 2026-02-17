//
//  HomeViewController.swift
//  MercadoBitcoin
//
//  Created by Gustavo Evangelista on 13/02/26.
//

import UIKit

class HomeViewController: UIViewController {
    // MARK: - Properties
    private let viewModel: HomeViewModelProtocol
    weak var delegate: MainCoordinatorDelegate?

    // MARK: - UI Components
    private lazy var tableView: UITableView = {
        let tableView = UITableView(frame: .zero, style: .plain)
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(ExchangeTableViewCell.self, forCellReuseIdentifier: "ExchangeCell")
        tableView.separatorStyle = .none
        tableView.rowHeight = UITableView.automaticDimension
        tableView.estimatedRowHeight = 100
        tableView.backgroundColor = .systemBackground
        tableView.isAccessibilityElement = false
        return tableView
    }()

    private lazy var loadingFooterView: UIView = {
        let view = UIView()
        view.frame = CGRect(x: 0, y: 0, width: UIScreen.main.bounds.width, height: 50)

        let activityIndicator = UIActivityIndicatorView(style: .medium)
        activityIndicator.translatesAutoresizingMaskIntoConstraints = false
        activityIndicator.startAnimating()
        view.addSubview(activityIndicator)

        NSLayoutConstraint.activate([
            activityIndicator.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            activityIndicator.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])

        return view
    }()

    private var loadingView = LoadingView(.home)
    
    private lazy var errorView: ErrorView = {
        let view = ErrorView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.isHidden = true
        return view
    }()


    // MARK: - Initialization
    init(viewModel: HomeViewModelProtocol) {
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
        viewModel.loadInitialData()
    }

    private func setupBindings() {
        viewModel.onExchangesUpdated = { [weak self] in
            self?.tableView.reloadData()
        }

        viewModel.onLoadingChanged = { [weak self] state in
            switch state {
            case .initial(let isLoading):
                self?.showInitialLoading(isLoading)

            case .pagination(let isLoading):
                self?.showPaginationLoading(isLoading)
            }
        }

        viewModel.onError = { [weak self] error in
            self?.showError(error)
        }
    }

    // MARK: - UI Helpers
    private func showInitialLoading(_ show: Bool) {
        loadingView.isHidden = !show
        tableView.isHidden = show
    }

    private func showPaginationLoading(_ show: Bool) {
        if show {
            let width = tableView.bounds.width > 0 ? tableView.bounds.width : UIScreen.main.bounds.width
            loadingFooterView.frame = CGRect(x: 0, y: 0, width: width, height: 50)
            tableView.tableFooterView = loadingFooterView
        } else {
            tableView.tableFooterView = nil
        }
    }
    
    private func showError(_ error: NetworkError) {
        loadingView.isHidden = true
        tableView.isHidden = true

        errorView.configure(with: error)
        errorView.isHidden = false

        errorView.onRetry = { [weak self] in
            self?.errorView.isHidden = true
            self?.tableView.isHidden = false
            self?.viewModel.loadInitialData()
        }
    }
}

extension HomeViewController: CodeView {
    func render() {
        title = MBLocalizable.Home.title
        view.backgroundColor = .systemBackground
    }

    func buildViewHierarchy() {
        view.addSubview(tableView)
        view.addSubview(loadingView)
        view.addSubview(errorView)
    }

    func setupConstraints() {
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            loadingView.topAnchor.constraint(equalTo: view.topAnchor),
            loadingView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            loadingView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            loadingView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            errorView.topAnchor.constraint(equalTo: view.topAnchor),
            errorView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            errorView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            errorView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
        ])
    }

    func configureAccessibility() {
        self.isAccessibilityElement = false
        tableView.isAccessibilityElement = false
        errorView.isAccessibilityElement = false
        loadingView.isAccessibilityElement = false
    }
}

// MARK: - UITableViewDataSource
extension HomeViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        viewModel.exchanges.count
    }

    // swiftlint:disable force_cast line_length
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "ExchangeCell", for: indexPath) as! ExchangeTableViewCell
        cell.configure(with: viewModel.exchanges[indexPath.row])
        return cell
    }
    // swiftlint:enable force_cast line_length
}

// MARK: - UITableViewDelegate
extension HomeViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, willDisplay cell: UITableViewCell, forRowAt indexPath: IndexPath) {
        if indexPath.row >= viewModel.exchanges.count - 3 && viewModel.hasMoreData && !viewModel.isLoading {
            viewModel.loadMoreExchanges()
        }
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        let exchange = viewModel.exchanges[indexPath.row]
        self.delegate?.navigation(action: .details(exchange: exchange))
    }
}
