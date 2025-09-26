//
//  NavigatorApp.swift
//  Navigator
//
//  Created by Shavkat Khoshimov on 25/09/25.
//

import SwiftUI

@main
struct NavigatorApp: App {
    var body: some Scene {
        WindowGroup {
            NavigationViewAssembly.make()
        }
    }
}
