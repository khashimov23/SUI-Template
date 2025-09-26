//
//  NavigationViewAssembly.swift
//  Navigator
//
//  Created by Shavkat Khoshimov on 26/09/25.
//

import Foundation
import SwiftUI

enum NavigationViewAssembly {
    @MainActor static func make() -> some View {
        NavigationView(
            viewModel: NavigationViewModel()
        )
    }
}
