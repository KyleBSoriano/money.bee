//
//  TransactionListView.swift
//  MoneyBee
//
//  Expandable transaction list component
//

import SwiftUI

struct TransactionListView: View {

    let transactions: [Transaction]
    @Binding var isExpanded: Bool

    private let previewCount = 3

    var body: some View {
        VStack(alignment: .leading, spacing: Theme.Spacing.md) {
            // Header with expand/collapse
            HStack {
                Text("transactions")
                    .font(.concertOne(20))
                    .foregroundColor(Theme.Colors.darkText)

                Spacer()

                Button(action: {
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                        isExpanded.toggle()
                    }
                }) {
                    Image(systemName: isExpanded ? "chevron.up" : "chevron.down")
                        .foregroundColor(Theme.Colors.peachyOrange)
                        .font(.system(size: 16, weight: .semibold))
                }
            }
            .padding(.horizontal, Theme.Spacing.lg)
            .padding(.top, Theme.Spacing.md)

            // Transaction items
            VStack(spacing: 0) {
                let displayTransactions = isExpanded ? transactions : Array(transactions.prefix(previewCount))

                ForEach(displayTransactions) { transaction in
                    TransactionRow(transaction: transaction)

                    if transaction.id != displayTransactions.last?.id {
                        Divider()
                            .padding(.leading, 60)
                    }
                }

                // Show more indicator
                if !isExpanded && transactions.count > previewCount {
                    HStack {
                        Spacer()
                        Text("+ \(transactions.count - previewCount) more")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(Theme.Colors.lightText)
                        Spacer()
                    }
                    .padding(.vertical, Theme.Spacing.sm)
                }
            }
            .padding(.bottom, Theme.Spacing.md)
        }
        .cardStyle()
    }
}

// MARK: - Transaction Row

struct TransactionRow: View {

    let transaction: Transaction

    var body: some View {
        HStack(spacing: Theme.Spacing.md) {
            // Category Icon
            Text(transaction.category.emoji)
                .font(.system(size: 32))
                .frame(width: 44, height: 44)
                .background(Theme.Colors.peachyOrange.opacity(0.2))
                .cornerRadius(Theme.CornerRadius.medium)

            // Transaction Info
            VStack(alignment: .leading, spacing: 4) {
                Text(transaction.merchant)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(Theme.Colors.darkText)

                HStack(spacing: Theme.Spacing.xs) {
                    Text(transaction.category.rawValue)
                        .font(.system(size: 14))
                        .foregroundColor(Theme.Colors.lightText)

                    Text("•")
                        .foregroundColor(Theme.Colors.lightText)

                    Text(transaction.shortDate)
                        .font(.system(size: 14))
                        .foregroundColor(Theme.Colors.lightText)
                }
            }

            Spacer()

            // Amount
            Text(transaction.formattedAmount)
                .font(.cochin(18))
                .foregroundColor(Theme.Colors.darkText)
        }
        .padding(.horizontal, Theme.Spacing.lg)
        .padding(.vertical, Theme.Spacing.md)
    }
}

// MARK: - Preview

struct TransactionListView_Previews: PreviewProvider {
    static var previews: some View {
        TransactionListView(
            transactions: Transaction.mockTransactions,
            isExpanded: .constant(false)
        )
        .padding()
        .background(Theme.Colors.creamBackground)
        .previewLayout(.sizeThatFits)
    }
}
