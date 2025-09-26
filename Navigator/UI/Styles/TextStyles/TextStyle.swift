//
//  TextStyle.swift
//  Navigator
//
//  Created by Shavkat Khoshimov on 25/09/25.
//


import SwiftUI

protocol TextStyle: ViewModifier {}

extension View {
    func textStyle<Style: TextStyle>(_ style: Style) -> some View {
        ModifiedContent(content: self, modifier: style)
    }
}
