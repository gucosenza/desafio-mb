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
    private weak var coordinator: HomeCoordinator?
    
    // MARK: - UI Components
    private lazy var tableView: UITableView = {
        let tableView = UITableView(frame: .zero, style: .plain)
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(ExchangeTableViewCell.self, forCellReuseIdentifier: "ExchangeCell")
        tableView.separatorStyle = .singleLine
        tableView.rowHeight = UITableView.automaticDimension
        tableView.estimatedRowHeight = 100
        tableView.backgroundColor = .systemBackground
        return tableView
    }()
    
    private lazy var loadingView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = .systemBackground
        view.isHidden = true
        
        let activityIndicator = UIActivityIndicatorView(style: .large)
        activityIndicator.translatesAutoresizingMaskIntoConstraints = false
        activityIndicator.startAnimating()
        
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Carregando corretoras..."
        label.font = .systemFont(ofSize: 16, weight: .medium)
        label.textColor = .secondaryLabel
        label.textAlignment = .center
        
        view.addSubview(activityIndicator)
        view.addSubview(label)
        
        NSLayoutConstraint.activate([
            activityIndicator.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            activityIndicator.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: -20),
            label.topAnchor.constraint(equalTo: activityIndicator.bottomAnchor, constant: 16),
            label.centerXAnchor.constraint(equalTo: view.centerXAnchor)
        ])
        
        return view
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
    
    // MARK: - Initialization
    init(viewModel: HomeViewModelProtocol, coordinator: HomeCoordinator) {
        self.viewModel = viewModel
        self.coordinator = coordinator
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
    
    // MARK: - Setup
    private func setupViews() {
        title = "Corretoras"
        view.backgroundColor = .systemBackground
        
        view.addSubview(tableView)
        view.addSubview(loadingView)
        
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            loadingView.topAnchor.constraint(equalTo: view.topAnchor),
            loadingView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            loadingView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            loadingView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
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
            // Atualizar o frame do footer antes de exibir
            let width = tableView.bounds.width > 0 ? tableView.bounds.width : UIScreen.main.bounds.width
            loadingFooterView.frame = CGRect(x: 0, y: 0, width: width, height: 50)
            tableView.tableFooterView = loadingFooterView
        } else {
            tableView.tableFooterView = nil
        }
    }
    
    private func showError(_ error: Error) {
        let alert = UIAlertController(
            title: "Erro",
            message: error.localizedDescription,
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: MBLocalizable.Home.tryAgain, style: .default) { [weak self] _ in
            self?.viewModel.loadInitialData()
        })
        alert.addAction(UIAlertAction(title: "OK", style: .cancel))
        present(alert, animated: true)
    }
}

// MARK: - UITableViewDataSource
extension HomeViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.exchanges.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "ExchangeCell", for: indexPath) as! ExchangeTableViewCell
        cell.configure(with: viewModel.exchanges[indexPath.row])
        return cell
    }
}

// MARK: - UITableViewDelegate
extension HomeViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, willDisplay cell: UITableViewCell, forRowAt indexPath: IndexPath) {
        // Scroll infinito: quando estiver próximo do final, carregar mais dados
        if indexPath.row >= viewModel.exchanges.count - 3 && viewModel.hasMoreData && !viewModel.isLoading {
            viewModel.loadMoreExchanges()
        }
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        let exchange = viewModel.exchanges[indexPath.row]
        coordinator?.showExchangeDetail(exchange: exchange)
    }
}
