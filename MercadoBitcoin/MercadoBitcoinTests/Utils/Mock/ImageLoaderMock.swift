//
//  ImageLoaderMock.swift
//  MercadoBitcoinTests
//
//  Created by Gustavo Evangelista on 18/02/26.
//

import UIKit
@testable import MercadoBitcoin

final class ImageLoaderMock: ImageLoaderProtocol {
    var imageToReturn: UIImage?

    init(image: UIImage? = nil) {
        self.imageToReturn = image
    }

    func loadImage(from urlString: String?, completion: @escaping (UIImage?) -> Void) {
        completion(imageToReturn)
    }
}
