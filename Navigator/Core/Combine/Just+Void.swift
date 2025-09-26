//
//  Just+Void.swift
//  Navigator
//
//  Created by Shavkat Khoshimov on 25/09/25.
//
import Combine

extension Just where Output == Void {
    init() {
        self.init(())
    }
}
