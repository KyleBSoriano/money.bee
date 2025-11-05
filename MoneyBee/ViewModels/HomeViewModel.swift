//
//  HomeViewModel.swift
//  MoneyBee
//
//  ViewModel for HomeView
//

import Foundation
import Combine

@MainActor
class HomeViewModel: ObservableObject {

    // MARK: - Published Properties

    @Published var transactions: [Transaction] = []
    @Published var currentBudget: Budget
    @Published var spendingSummary: SpendingSummary
    @Published var selectedDate: Date = Date()
    @Published var isTransactionListExpanded: Bool = false

    // MARK: - Initialization

    init() {
        // Initialize with default weekly budget
        let budget = Budget(
            amount: 500.00,
            period: .weekly,
            startDate: Calendar.current.startOfWeek(for: Date())
        )

        self.currentBudget = budget
        self.spendingSummary = SpendingSummary(
            transactions: [],
            budget: budget
        )

        // Load mock data for development
        loadMockData()
    }

    // MARK: - Data Loading

    func loadMockData() {
        self.transactions = Transaction.mockTransactions
        updateSpendingSummary()
    }

    func loadTransactions() async {
        // TODO: Implement Supabase data fetching
        // For now, use mock data
        transactions = Transaction.mockTransactions
        updateSpendingSummary()
    }

    // MARK: - Transaction Management

    func addTransaction(_ transaction: Transaction) {
        transactions.insert(transaction, at: 0)
        updateSpendingSummary()
        // TODO: Sync to Supabase
    }

    func deleteTransaction(_ transaction: Transaction) {
        transactions.removeAll { $0.id == transaction.id }
        updateSpendingSummary()
        // TODO: Delete from Supabase
    }

    // MARK: - Budget Management

    func updateBudget(amount: Double, period: BudgetPeriod) {
        let budget = Budget(
            amount: amount,
            period: period,
            startDate: period == .weekly
                ? Calendar.current.startOfWeek(for: Date())
                : Calendar.current.startOfMonth(for: Date())
        )
        self.currentBudget = budget
        updateSpendingSummary()
        // TODO: Sync to Supabase
    }

    private func updateSpendingSummary() {
        spendingSummary = SpendingSummary(
            transactions: transactions,
            budget: currentBudget
        )
    }

    // MARK: - Date Helpers

    func transactionsForDate(_ date: Date) -> [Transaction] {
        transactions.filter { Calendar.current.isDate($0.date, inSameDayAs: date) }
    }

    func hasTransactionsForDate(_ date: Date) -> Bool {
        !transactionsForDate(date).isEmpty
    }

    func weeklyTransactions() -> [Transaction] {
        let startOfWeek = Calendar.current.startOfWeek(for: Date())
        let endOfWeek = Calendar.current.date(byAdding: .day, value: 7, to: startOfWeek)!

        return transactions.filter { transaction in
            transaction.date >= startOfWeek && transaction.date <= endOfWeek
        }
    }
}

// MARK: - Calendar Extension

extension Calendar {
    func startOfWeek(for date: Date) -> Date {
        let components = dateComponents([.yearForWeekOfYear, .weekOfYear], from: date)
        return self.date(from: components)!
    }

    func startOfMonth(for date: Date) -> Date {
        let components = dateComponents([.year, .month], from: date)
        return self.date(from: components)!
    }
}
