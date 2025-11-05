//
//  MoneyBeeApp.swift
//  MoneyBee
//
//  Main app entry point
//

import SwiftUI

@main
struct MoneyBeeApp: App {

    init() {
        // Configure app appearance
        setupAppearance()
    }

    var body: some Scene {
        WindowGroup {
            HomeView()
        }
    }

    private func setupAppearance() {
        // Set global tint color
        UIView.appearance().tintColor = UIColor(Theme.Colors.peachyOrange)
    }
}
