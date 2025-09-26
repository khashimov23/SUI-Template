//
//  NavigationView.swift
//  Navigator
//
//  Created by Shavkat Khoshimov on 25/09/25.
//

import Foundation
import SwiftUI
import Combine
import Observation

@Observable
@MainActor
final class NavigationViewModel {
    struct State {
        var isLoading: Bool
        var error: Error?
        
        mutating func reset() {
            self.isLoading = false
            self.error = nil
        }
    }
    
    enum Route: Hashable {
        case child
    }
    
    enum Action {
        case itemTapped(index: Int)
    }
    
    var path: [Route] = []
    
    private var state = State(isLoading: false)
    private var cancellables: [AnyCancellable] = []
    
    func toDestination(from path: Route) -> some View {
        path.destination
    }

    func onAppear() {
        
    }
}

extension NavigationViewModel.Route {
    @MainActor
    var destination: some View {
        switch self {
        case .child:
            EmptyView()
            // ChildAssembly.make()
        }
    }
}
