//
//  Response.swift
//  Navigator
//
//  Created by Shavkat Khoshimov on 25/09/25.
//


import Foundation

struct Response<T: Codable>: Codable {
    let body: T
    let date: Date
}
