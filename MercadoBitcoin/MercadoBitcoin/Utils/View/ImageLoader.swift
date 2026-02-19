//
//  ImageLoader.swift
//  MercadoBitcoin
//
//  Created by Gustavo Evangelista on 18/02/26.
//

import UIKit

protocol ImageLoaderProtocol {
    func loadImage(from urlString: String?, completion: @escaping (UIImage?) -> Void)
}

final class ImageLoader: ImageLoaderProtocol {
    private let cache = NSCache<NSString, UIImage>()

    func loadImage(from urlString: String?, completion: @escaping (UIImage?) -> Void) {
        guard let urlString,
              let url = URL(string: urlString) else {
            completion(nil)
            return
        }

        // Cache
        if let cachedImage = cache.object(forKey: urlString as NSString) {
            completion(cachedImage)
            return
        }

        URLSession.shared.dataTask(with: url) { [weak self] data, _, _ in
            guard let data,
                  let image = UIImage(data: data) else {
                completion(nil)
                return
            }

            self?.cache.setObject(image, forKey: urlString as NSString)
            completion(image)
        }.resume()
    }
}
