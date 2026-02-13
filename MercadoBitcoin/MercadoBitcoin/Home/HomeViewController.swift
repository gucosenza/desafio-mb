//
//  HomeViewController.swift
//  MercadoBitcoin
//
//  Created by Gustavo Evangelista on 13/02/26.
//

import UIKit

class HomeViewController: UIViewController {
    
    // MARK: - Properties
    private let service: HomeServiceProtocol
    private var exchanges: [ExchangeDetail] = []
    private var isLoading = false
    private var hasMoreData = true
    private var currentPage = 1
    private let pageSize = 20
    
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
        let view = UIView(frame: CGRect(x: 0, y: 0, width: tableView.frame.width, height: 50))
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
    init(service: HomeServiceProtocol = HomeService()) {
        self.service = service
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setupViews()
        loadInitialData()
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
    
    // MARK: - Data Loading
    private func loadInitialData() {
        showLoading(true)
        loadExchanges(page: 1)
    }
    
    private func loadExchanges(page: Int) {
        guard !isLoading && hasMoreData else { return }
        
        isLoading = true
        
        service.fetchExchangeList(start: (page - 1) * pageSize + 1, limit: pageSize) { [weak self] result in
            guard let self = self else { return }
            
            switch result {
            case .success(let response):
                let exchangeIds = response.data.map { $0.id }
                
                if exchangeIds.isEmpty {
                    self.hasMoreData = false
                    self.isLoading = false
                    self.showLoading(false)
                    return
                }
                
                // Buscar detalhes das corretoras
                self.service.fetchExchangeDetails(ids: exchangeIds) { [weak self] detailsResult in
                    guard let self = self else { return }
                    
                    switch detailsResult {
                    case .success(let details):
                        DispatchQueue.main.async {
                            if page == 1 {
                                self.exchanges = details
                            } else {
                                self.exchanges.append(contentsOf: details)
                            }
                            
                            self.tableView.reloadData()
                            self.isLoading = false
                            self.currentPage = page
                            
                            // Se recebemos menos itens que o esperado, não há mais dados
                            if details.count < self.pageSize {
                                self.hasMoreData = false
                            }
                            
                            // Esconder loading apenas na primeira página
                            if page == 1 {
                                self.showLoading(false)
                            } else {
                                self.tableView.tableFooterView = nil
                            }
                        }
                        
                    case .failure(let error):
                        DispatchQueue.main.async {
                            self.isLoading = false
                            if page == 1 {
                                self.showLoading(false)
                                self.showError(error)
                            } else {
                                self.tableView.tableFooterView = nil
                            }
                        }
                    }
                }
                
            case .failure(let error):
                DispatchQueue.main.async {
                    self.isLoading = false
                    if page == 1 {
                        self.showLoading(false)
                        self.showError(error)
                    } else {
                        self.tableView.tableFooterView = nil
                    }
                }
            }
        }
    }
    
    private func loadMoreExchanges() {
        guard !isLoading && hasMoreData else { return }
        tableView.tableFooterView = loadingFooterView
        loadExchanges(page: currentPage + 1)
    }
    
    // MARK: - UI Helpers
    private func showLoading(_ show: Bool) {
        loadingView.isHidden = !show
        tableView.isHidden = show
    }
    
    private func showError(_ error: Error) {
        let alert = UIAlertController(
            title: "Erro",
            message: error.localizedDescription,
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "Tentar novamente", style: .default) { [weak self] _ in
            self?.loadInitialData()
        })
        alert.addAction(UIAlertAction(title: "OK", style: .cancel))
        present(alert, animated: true)
    }
}

// MARK: - UITableViewDataSource
extension HomeViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return exchanges.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "ExchangeCell", for: indexPath) as! ExchangeTableViewCell
        cell.configure(with: exchanges[indexPath.row])
        return cell
    }
}

// MARK: - UITableViewDelegate
extension HomeViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, willDisplay cell: UITableViewCell, forRowAt indexPath: IndexPath) {
        // Scroll infinito: quando estiver próximo do final, carregar mais dados
        if indexPath.row >= exchanges.count - 3 && hasMoreData && !isLoading {
            loadMoreExchanges()
        }
    }
}
