//
//  BottomNavigationView.swift
//  MoneyBee
//
//  Bottom navigation with profile and add transaction buttons
//

import SwiftUI

struct BottomNavigationView: View {

    let onAddTransaction: () -> Void
    let onProfile: () -> Void

    var body: some View {
        HStack(spacing: Theme.Spacing.xl) {
            // Profile Button
            Button(action: onProfile) {
                Image(systemName: "person.circle.fill")
                    .font(.system(size: 28))
                    .foregroundColor(Theme.Colors.peachyOrange)
                    .frame(width: 60, height: 60)
                    .background(Color.white)
                    .cornerRadius(30)
                    .shadow(
                        color: Theme.Shadow.button.color,
                        radius: Theme.Shadow.button.radius,
                        x: Theme.Shadow.button.x,
                        y: Theme.Shadow.button.y
                    )
            }

            // Add Transaction Button (Larger, centered)
            Button(action: onAddTransaction) {
                Image(systemName: "plus")
                    .font(.system(size: 32, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(width: 70, height: 70)
                    .background(
                        LinearGradient(
                            colors: [
                                Theme.Colors.peachyOrange,
                                Theme.Colors.peachyOrange.opacity(0.8)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .cornerRadius(35)
                    .shadow(
                        color: Theme.Colors.peachyOrange.opacity(0.4),
                        radius: 12,
                        x: 0,
                        y: 6
                    )
            }

            // Spacer for balance (no third button for now)
            Circle()
                .fill(Color.clear)
                .frame(width: 60, height: 60)
        }
        .padding(.horizontal, Theme.Spacing.xl)
        .padding(.vertical, Theme.Spacing.md)
        .background(
            Theme.Colors.creamBackground
                .ignoresSafeArea(edges: .bottom)
                .shadow(color: Color.black.opacity(0.1), radius: 10, x: 0, y: -5)
        )
    }
}

// MARK: - Preview

struct BottomNavigationView_Previews: PreviewProvider {
    static var previews: some View {
        VStack {
            Spacer()
            BottomNavigationView(
                onAddTransaction: {},
                onProfile: {}
            )
        }
        .background(Theme.Colors.creamBackground)
    }
}
