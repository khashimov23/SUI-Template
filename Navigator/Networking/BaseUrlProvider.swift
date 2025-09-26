//
//  BaseUrlProvider.swift
//  Navigator
//
//  Created by Shavkat Khoshimov on 25/09/25.
//

import Foundation

protocol BaseUrlProviderInput: AnyObject {
    var baseURL: String { get }
}

final class BaseUrlProvider: BaseUrlProviderInput {
    private let environment: AppEnvironment
    
    init(environment: AppEnvironment) {
        self.environment = environment
    }
    
    var baseURL: String {
        switch self.environment {
        case .development:
            "https://dev."
        case .production:
            "https://prod."
        }
    }
}
