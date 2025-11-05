//
//  WeekSpendingCard.swift
//  MoneyBee
//
//  Weekly spending summary card
//

import SwiftUI

struct WeekSpendingCard: View {

    let spendingSummary: SpendingSummary
    let budget: Budget

    var body: some View {
        VStack(alignment: .leading, spacing: Theme.Spacing.md) {
            // Title
            Text("this week")
                .font(.concertOne(24))
                .foregroundColor(Theme.Colors.darkText)

            // Spending Amount
            HStack(alignment: .firstTextBaseline, spacing: Theme.Spacing.sm) {
                Text("$")
                    .font(.cochin(32))
                    .foregroundColor(Theme.Colors.peachyOrange)

                Text(formattedAmount(spendingSummary.total))
                    .font(.cochin(64))
                    .foregroundColor(Theme.Colors.darkText)

                Spacer()
            }

            // Progress Bar
            VStack(alignment: .leading, spacing: Theme.Spacing.xs) {
                GeometryReader { geometry in
                    ZStack(alignment: .leading) {
                        // Background
                        RoundedRectangle(cornerRadius: Theme.CornerRadius.small)
                            .fill(Color.gray.opacity(0.2))
                            .frame(height: 8)

                        // Progress
                        RoundedRectangle(cornerRadius: Theme.CornerRadius.small)
                            .fill(progressColor)
                            .frame(
                                width: min(
                                    CGFloat(spendingSummary.percentageUsed) * geometry.size.width,
                                    geometry.size.width
                                ),
                                height: 8
                            )
                    }
                }
                .frame(height: 8)

                // Budget Info
                HStack {
                    if spendingSummary.isOverBudget {
                        Text("over budget by \(spendingSummary.formattedRemaining)")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(Theme.Colors.warning)
                    } else {
                        Text("\(spendingSummary.formattedRemaining) left")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(Theme.Colors.lightText)
                    }

                    Spacer()

                    Text("of \(budget.formattedAmount)")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(Theme.Colors.lightText)
                }
            }
        }
        .padding(Theme.Spacing.lg)
        .cardStyle()
    }

    // MARK: - Helpers

    private var progressColor: Color {
        if spendingSummary.isOverBudget {
            return Theme.Colors.warning
        } else if spendingSummary.percentageUsed > 0.8 {
            return Color.orange
        } else {
            return Theme.Colors.peachyOrange
        }
    }

    private func formattedAmount(_ amount: Double) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.maximumFractionDigits = 2
        formatter.minimumFractionDigits = 2
        return formatter.string(from: NSNumber(value: amount)) ?? String(format: "%.2f", amount)
    }
}

// MARK: - Preview

struct WeekSpendingCard_Previews: PreviewProvider {
    static var previews: some View {
        let budget = Budget(amount: 500, period: .weekly)
        let mockTransactions = Transaction.mockTransactions
        let summary = SpendingSummary(transactions: mockTransactions, budget: budget)

        return WeekSpendingCard(spendingSummary: summary, budget: budget)
            .padding()
            .background(Theme.Colors.creamBackground)
            .previewLayout(.sizeThatFits)
    }
}
