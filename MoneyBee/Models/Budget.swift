//
//  Budget.swift
//  MoneyBee
//
//  Budget data model
//

import Foundation

struct Budget: Identifiable, Codable {
    let id: UUID
    let amount: Double
    let period: BudgetPeriod
    let startDate: Date

    init(
        id: UUID = UUID(),
        amount: Double,
        period: BudgetPeriod,
        startDate: Date = Date()
    ) {
        self.id = id
        self.amount = amount
        self.period = period
        self.startDate = startDate
    }

    // MARK: - Computed Properties

    var formattedAmount: String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencyCode = "USD"
        return formatter.string(from: NSNumber(value: amount)) ?? "$\(amount)"
    }

    var endDate: Date {
        switch period {
        case .weekly:
            return Calendar.current.date(byAdding: .day, value: 7, to: startDate)!
        case .monthly:
            return Calendar.current.date(byAdding: .month, value: 1, to: startDate)!
        }
    }

    var isActive: Bool {
        let now = Date()
        return now >= startDate && now <= endDate
    }
}

// MARK: - Budget Period

enum BudgetPeriod: String, Codable, CaseIterable {
    case weekly = "Weekly"
    case monthly = "Monthly"
}

// MARK: - Spending Summary

struct SpendingSummary {
    let total: Double
    let budget: Double
    let remaining: Double
    let percentageUsed: Double
    let isOverBudget: Bool

    init(transactions: [Transaction], budget: Budget) {
        let budgetStart = budget.startDate
        let budgetEnd = budget.endDate

        // Filter transactions within budget period
        let relevantTransactions = transactions.filter { transaction in
            transaction.date >= budgetStart && transaction.date <= budgetEnd
        }

        self.total = relevantTransactions.reduce(0) { $0 + $1.amount }
        self.budget = budget.amount
        self.remaining = budget.amount - total
        self.percentageUsed = total / budget.amount
        self.isOverBudget = total > budget.amount
    }

    var formattedTotal: String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencyCode = "USD"
        return formatter.string(from: NSNumber(value: total)) ?? "$\(total)"
    }

    var formattedRemaining: String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencyCode = "USD"
        let value = abs(remaining)
        return formatter.string(from: NSNumber(value: value)) ?? "$\(value)"
    }
}
