//
//  AlertManager+Environment.swift
//  Navigator
//
//  Created by Shavkat Khoshimov on 25/09/25.
//


import SwiftUI

private struct AlertManagerKey: EnvironmentKey {
    static let defaultValue: AlertManager = AlertManager()
}

extension EnvironmentValues {
    public var alertManager: AlertManager {
        get { self[AlertManagerKey.self] }
        set { self[AlertManagerKey.self] = newValue }
    }
}

extension View {
    @inlinable
    func alertManager(_ alertManager: AlertManager) -> some View {
        environment(\.alertManager, alertManager)
    }
}
