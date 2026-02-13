//
//  HomeViewModel.swift
//  MercadoBitcoin
//
//  Created by Gustavo Evangelista on 13/02/26.
//

import Foundation

enum LoadingState {
    case initial(Bool)
    case pagination(Bool)
}

protocol HomeViewModelProtocol: AnyObject {
    var exchanges: [ExchangeDetail] { get }
    var isLoading: Bool { get }
    var hasMoreData: Bool { get }
    var onExchangesUpdated: (() -> Void)? { get set }
    var onLoadingChanged: ((LoadingState) -> Void)? { get set }
    var onError: ((Error) -> Void)? { get set }
    
    func loadInitialData()
    func loadMoreExchanges()
}

class HomeViewModel: HomeViewModelProtocol {
    private let service: HomeServiceProtocol
    private(set) var exchanges: [ExchangeDetail] = []
    private(set) var isLoading: Bool = false
    private(set) var hasMoreData: Bool = true
    private var currentPage: Int = 1
    private let pageSize: Int = 20
    
    var onExchangesUpdated: (() -> Void)?
    var onLoadingChanged: ((LoadingState) -> Void)?
    var onError: ((Error) -> Void)?
    
    init(service: HomeServiceProtocol) {
        self.service = service
    }
    
    func loadInitialData() {
        guard !isLoading else { return }
        currentPage = 1
        hasMoreData = true
        exchanges = []
        loadExchanges(page: 1)
    }
    
    func loadMoreExchanges() {
        guard !isLoading && hasMoreData else { return }
        loadExchanges(page: currentPage + 1)
    }
    
    private func loadExchanges(page: Int) {
        guard !isLoading && hasMoreData else { return }
        
        isLoading = true
        self.setOnLoadingChanged(true, page)
        
        service.fetchExchangeList(start: (page - 1) * pageSize + 1, limit: pageSize) { [weak self] result in
            guard let self = self else { return }
            
            switch result {
            case .success(let response):
                let exchangeIds = response.data.map { $0.id }
                
                if exchangeIds.isEmpty {
                    self.hasMoreData = false
                    self.isLoading = false
                    self.setOnLoadingChanged(false, page)
                    return
                }
                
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
                            
                            self.isLoading = false
                            self.currentPage = page
                            
                            if details.count < self.pageSize {
                                self.hasMoreData = false
                            }
                            
                            self.setOnLoadingChanged(false, page)
                            self.onExchangesUpdated?()
                        }
                        
                    case .failure(let error):
                        DispatchQueue.main.async {
                            self.isLoading = false
                            self.setOnLoadingChanged(false, page)
                            self.onError?(error)
                        }
                    }
                }
                
            case .failure(let error):
                DispatchQueue.main.async {
                    self.isLoading = false
                    self.setOnLoadingChanged(false, page)
                    self.onError?(error)
                }
            }
        }
    }
    
    func setOnLoadingChanged(_ value: Bool, _ page: Int) {
        if page > 1 {
            self.onLoadingChanged?(.pagination(value))
        } else {
            self.onLoadingChanged?(.initial(value))
        }
    }
}

