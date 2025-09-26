//
//  PassthroughSubject+Extensions.swift
//  Navigator
//
//  Created by Shavkat Khoshimov on 25/09/25.
//

import Combine

extension PassthroughSubject where Output == Void {
    func send() {
        self.send(())
    }
}
