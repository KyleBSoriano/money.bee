//
//  HomeView.swift
//  MoneyBee
//
//  Main home screen view
//

import SwiftUI

struct HomeView: View {

    @StateObject private var viewModel = HomeViewModel()
    @State private var showAddTransaction = false

    var body: some View {
        ZStack {
            // Background
            Theme.Colors.creamBackground
                .ignoresSafeArea()

            VStack(spacing: 0) {
                // Header
                header
                    .padding(.top, Theme.Spacing.lg)
                    .padding(.bottom, Theme.Spacing.md)

                ScrollView(showsIndicators: false) {
                    VStack(spacing: Theme.Spacing.lg) {
                        // This Week Card
                        WeekSpendingCard(
                            spendingSummary: viewModel.spendingSummary,
                            budget: viewModel.currentBudget
                        )
                        .padding(.horizontal, Theme.Spacing.md)

                        // Transaction List
                        TransactionListView(
                            transactions: viewModel.weeklyTransactions(),
                            isExpanded: $viewModel.isTransactionListExpanded
                        )
                        .padding(.horizontal, Theme.Spacing.md)

                        // Monthly Calendar
                        MonthlyCalendarView(
                            selectedDate: $viewModel.selectedDate,
                            hasTransactions: { date in
                                viewModel.hasTransactionsForDate(date)
                            }
                        )
                        .padding(.horizontal, Theme.Spacing.md)

                        Spacer(minLength: 100)
                    }
                    .padding(.vertical, Theme.Spacing.md)
                }

                Spacer()
            }

            // Bottom Navigation
            VStack {
                Spacer()
                BottomNavigationView(
                    onAddTransaction: {
                        showAddTransaction = true
                    },
                    onProfile: {
                        // TODO: Navigate to profile
                    }
                )
            }
        }
        .sheet(isPresented: $showAddTransaction) {
            AddTransactionView(onAdd: { transaction in
                viewModel.addTransaction(transaction)
            })
        }
    }

    // MARK: - Header

    private var header: some View {
        Text("money.bee")
            .font(.cochin(32, weight: .bold))
            .foregroundColor(Theme.Colors.darkText)
            .frame(maxWidth: .infinity)
    }
}

// MARK: - Preview

struct HomeView_Previews: PreviewProvider {
    static var previews: some View {
        HomeView()
    }
}
