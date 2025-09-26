//
//  Button+Extensions.swift
//  Navigator
//
//  Created by Shavkat Khoshimov on 25/09/25.
//

import SwiftUI
import Combine

extension Button {
    init(action: PassthroughSubject<Void, Never>, @ViewBuilder label: () -> Label) {
        self.init(action: { action.send() }, label: label)
    }
}
