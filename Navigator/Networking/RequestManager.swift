//
//  RequestManager.swift
//  Navigator
//
//  Created by Shavkat Khoshimov on 25/09/25.
//


import Foundation

protocol RequestManagerInput: AnyObject {
    func request<T>(_ request: Request<T>) async throws -> Response<T> where T : Codable
}

final class RequestManager: RequestManagerInput {
    private let baseUrlProvider: BaseUrlProviderInput
    private lazy var jsonDecoder: JSONDecoder = {
        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        return decoder
    }()
    
    init(baseUrlProvider: BaseUrlProviderInput) {
        self.baseUrlProvider = baseUrlProvider
    }

    func request<T>(_ request: Request<T>) async throws -> Response<T> where T : Codable {
        var urlRequest = URLRequest(url: try self.makeUrl(forApi: request.api, path: request.path, queries: request.queries))
        urlRequest.httpMethod = request.method.rawValue
        urlRequest.setValue("application/json", forHTTPHeaderField: "Content-Type")
        let (data, _) = try await URLSession.shared.data(for: urlRequest)
        let decodedBody = try self.jsonDecoder.decode(T.self, from: data)
        return Response(body: decodedBody, date: .now)
    }
    
    private func makeUrl(forApi api: Api, path: String, queries: [String : String]) throws -> URL {
        guard let baseURL = URL(string: self.baseUrlProvider.baseURL) else { throw CoreError.invalidRequest }
        return baseURL
            .appending(path: api.rawValue)
            .appending(path: path)
            .appending(queryItems: self.makeQueryItems(fromItems: queries))
    }
    
    private func makeQueryItems(fromItems items: [String : String]) -> [URLQueryItem] {
        items.map { URLQueryItem(name: $0, value: $1) }
    }
}
