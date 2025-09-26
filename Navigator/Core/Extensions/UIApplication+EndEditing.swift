//
//  UIApplication+EndEditing.swift
//  Navigator
//
//  Created by Shavkat Khoshimov on 25/09/25.
//

import UIKit
import SwiftUI

extension UIApplication {
    func endEditing() {
        sendAction(
            #selector(UIResponder.resignFirstResponder),
            to: nil,
            from: nil,
            for: nil)
    }
}

extension View {
    func endEditing() {
        UIApplication.shared.endEditing()
    }
}

