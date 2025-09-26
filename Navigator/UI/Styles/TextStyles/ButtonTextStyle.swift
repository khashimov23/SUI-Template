//
//  ButtonTextStyle.swift
//  Navigator
//
//  Created by Shavkat Khoshimov on 25/09/25.
//


import SwiftUI

struct ButtonTextStyle: TextStyle {
    @ScaledMetric private var fontSize: CGFloat = 18.0
    
    func body(content: Content) -> some View {
        content
            .font(.system(size: self.fontSize, weight: .semibold, design: .rounded))
    }
}

extension TextStyle where Self == ButtonTextStyle {
    static var button: Self {
        ButtonTextStyle()
    }
}
