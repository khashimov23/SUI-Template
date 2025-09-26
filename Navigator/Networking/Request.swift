//
//  Request.swift
//  Navigator
//
//  Created by Shavkat Khoshimov on 25/09/25.
//

import Foundation

struct Request<T: Codable>: Codable {
    let path: String
    let method: RequestMethod
    let api: Api
    let queries: [String: String]
    
    var cacheKey: String {
        self.path +
        self.method.rawValue +
        self.api.rawValue +
        self.queries.sorted(by: { $0.key < $1.key }).map { $0.key + $0.value }.joined()
    }
}

enum RequestMethod: String, Codable {
    case get = "GET"
    case post = "POST"
}
