//
//  NavigationView.swift
//  Navigator
//
//  Created by Shavkat Khoshimov on 25/09/25.
//

import SwiftUI

private typealias NavigationPath = NavigationViewModel.Route

struct NavigationView: View {
    @Bindable var viewModel: NavigationViewModel
    
    init(viewModel: NavigationViewModel) {
        self._viewModel = Bindable(wrappedValue: viewModel)
    }
    
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Hello, world!")
        }
        .padding()
    }
}

#Preview {
    NavigationView(viewModel: NavigationViewModel())
}
