//
//  ImageUrlProvider.swift
//  Navigator
//
//  Created by Shavkat Khoshimov on 25/09/25.
//

import Foundation

protocol ImageUrlProviderInput: AnyObject {
    var imageUrl: String { get }
}

final class ImageUrlProvider: ImageUrlProviderInput {
    private let environment: AppEnvironment

    init(environment: AppEnvironment) {
        self.environment = environment
    }

    var imageUrl: String {
        switch self.environment {
        case .development:
            "https://dev."
        case .production:
            "https://prod."
        }
    }
}
