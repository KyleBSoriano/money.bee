//
//  Transaction.swift
//  MoneyBee
//
//  Transaction data model
//

import Foundation

struct Transaction: Identifiable, Codable, Hashable {
    let id: UUID
    let amount: Double
    let merchant: String
    let category: TransactionCategory
    let date: Date
    let notes: String?
    let isManual: Bool
    let plaidTransactionId: String?

    init(
        id: UUID = UUID(),
        amount: Double,
        merchant: String,
        category: TransactionCategory,
        date: Date = Date(),
        notes: String? = nil,
        isManual: Bool = true,
        plaidTransactionId: String? = nil
    ) {
        self.id = id
        self.amount = amount
        self.merchant = merchant
        self.category = category
        self.date = date
        self.notes = notes
        self.isManual = isManual
        self.plaidTransactionId = plaidTransactionId
    }

    // MARK: - Computed Properties

    var formattedAmount: String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencyCode = "USD"
        return formatter.string(from: NSNumber(value: amount)) ?? "$\(amount)"
    }

    var formattedDate: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        return formatter.string(from: date)
    }

    var shortDate: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMM d"
        return formatter.string(from: date)
    }
}

// MARK: - Transaction Category

enum TransactionCategory: String, Codable, CaseIterable {
    case food = "Food"
    case transport = "Transport"
    case shopping = "Shopping"
    case entertainment = "Entertainment"
    case bills = "Bills"
    case health = "Health"
    case travel = "Travel"
    case groceries = "Groceries"
    case other = "Other"

    var emoji: String {
        switch self {
        case .food: return "🍽️"
        case .transport: return "🚗"
        case .shopping: return "🛍️"
        case .entertainment: return "🎬"
        case .bills: return "📄"
        case .health: return "🏥"
        case .travel: return "✈️"
        case .groceries: return "🛒"
        case .other: return "📌"
        }
    }
}

// MARK: - Mock Data

extension Transaction {
    static let mockTransactions: [Transaction] = [
        Transaction(
            amount: 45.50,
            merchant: "Whole Foods",
            category: .groceries,
            date: Calendar.current.date(byAdding: .day, value: -1, to: Date())!
        ),
        Transaction(
            amount: 12.00,
            merchant: "Coffee Shop",
            category: .food,
            date: Calendar.current.date(byAdding: .day, value: -1, to: Date())!
        ),
        Transaction(
            amount: 85.00,
            merchant: "Gas Station",
            category: .transport,
            date: Calendar.current.date(byAdding: .day, value: -2, to: Date())!
        ),
        Transaction(
            amount: 120.00,
            merchant: "Restaurant",
            category: .food,
            date: Calendar.current.date(byAdding: .day, value: -3, to: Date())!
        ),
        Transaction(
            amount: 35.99,
            merchant: "Amazon",
            category: .shopping,
            date: Calendar.current.date(byAdding: .day, value: -4, to: Date())!
        )
    ]
}
