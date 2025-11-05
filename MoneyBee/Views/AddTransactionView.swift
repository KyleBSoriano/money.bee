//
//  AddTransactionView.swift
//  MoneyBee
//
//  Manual transaction entry view
//

import SwiftUI

struct AddTransactionView: View {

    @Environment(\.dismiss) var dismiss
    let onAdd: (Transaction) -> Void

    @State private var amount: String = ""
    @State private var merchant: String = ""
    @State private var selectedCategory: TransactionCategory = .other
    @State private var selectedDate: Date = Date()
    @State private var notes: String = ""

    var body: some View {
        NavigationView {
            ZStack {
                Theme.Colors.creamBackground
                    .ignoresSafeArea()

                ScrollView {
                    VStack(spacing: Theme.Spacing.lg) {
                        // Amount Input
                        VStack(alignment: .leading, spacing: Theme.Spacing.sm) {
                            Text("Amount")
                                .font(.concertOne(18))
                                .foregroundColor(Theme.Colors.darkText)

                            HStack(spacing: Theme.Spacing.sm) {
                                Text("$")
                                    .font(.cochin(32))
                                    .foregroundColor(Theme.Colors.peachyOrange)

                                TextField("0.00", text: $amount)
                                    .font(.cochin(32))
                                    .keyboardType(.decimalPad)
                                    .foregroundColor(Theme.Colors.darkText)
                            }
                            .padding()
                            .background(Color.white.opacity(0.8))
                            .cornerRadius(Theme.CornerRadius.medium)
                        }

                        // Merchant Input
                        VStack(alignment: .leading, spacing: Theme.Spacing.sm) {
                            Text("Merchant")
                                .font(.concertOne(18))
                                .foregroundColor(Theme.Colors.darkText)

                            TextField("Where did you spend?", text: $merchant)
                                .font(.system(size: 16))
                                .padding()
                                .background(Color.white.opacity(0.8))
                                .cornerRadius(Theme.CornerRadius.medium)
                        }

                        // Category Selection
                        VStack(alignment: .leading, spacing: Theme.Spacing.sm) {
                            Text("Category")
                                .font(.concertOne(18))
                                .foregroundColor(Theme.Colors.darkText)

                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: Theme.Spacing.md) {
                                    ForEach(TransactionCategory.allCases, id: \.self) { category in
                                        CategoryButton(
                                            category: category,
                                            isSelected: selectedCategory == category,
                                            onTap: {
                                                selectedCategory = category
                                            }
                                        )
                                    }
                                }
                            }
                        }

                        // Date Picker
                        VStack(alignment: .leading, spacing: Theme.Spacing.sm) {
                            Text("Date")
                                .font(.concertOne(18))
                                .foregroundColor(Theme.Colors.darkText)

                            DatePicker(
                                "",
                                selection: $selectedDate,
                                displayedComponents: .date
                            )
                            .datePickerStyle(.compact)
                            .padding()
                            .background(Color.white.opacity(0.8))
                            .cornerRadius(Theme.CornerRadius.medium)
                        }

                        // Notes Input
                        VStack(alignment: .leading, spacing: Theme.Spacing.sm) {
                            Text("Notes (Optional)")
                                .font(.concertOne(18))
                                .foregroundColor(Theme.Colors.darkText)

                            TextField("Add a note...", text: $notes, axis: .vertical)
                                .font(.system(size: 16))
                                .lineLimit(3...6)
                                .padding()
                                .background(Color.white.opacity(0.8))
                                .cornerRadius(Theme.CornerRadius.medium)
                        }

                        // Add Button
                        Button(action: addTransaction) {
                            Text("Add Transaction")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding()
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
                                .cornerRadius(Theme.CornerRadius.medium)
                                .shadow(
                                    color: Theme.Colors.peachyOrange.opacity(0.3),
                                    radius: 8,
                                    x: 0,
                                    y: 4
                                )
                        }
                        .disabled(!isValid)
                        .opacity(isValid ? 1.0 : 0.5)
                        .padding(.top, Theme.Spacing.md)
                    }
                    .padding(Theme.Spacing.lg)
                }
            }
            .navigationTitle("Add Transaction")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                    .foregroundColor(Theme.Colors.peachyOrange)
                }
            }
        }
    }

    // MARK: - Computed Properties

    private var isValid: Bool {
        guard let amountValue = Double(amount), amountValue > 0 else {
            return false
        }
        return !merchant.trimmingCharacters(in: .whitespaces).isEmpty
    }

    // MARK: - Actions

    private func addTransaction() {
        guard let amountValue = Double(amount) else { return }

        let transaction = Transaction(
            amount: amountValue,
            merchant: merchant,
            category: selectedCategory,
            date: selectedDate,
            notes: notes.isEmpty ? nil : notes,
            isManual: true
        )

        onAdd(transaction)
        dismiss()
    }
}

// MARK: - Category Button

struct CategoryButton: View {

    let category: TransactionCategory
    let isSelected: Bool
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            VStack(spacing: Theme.Spacing.xs) {
                Text(category.emoji)
                    .font(.system(size: 32))

                Text(category.rawValue)
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(isSelected ? .white : Theme.Colors.darkText)
            }
            .padding(.horizontal, Theme.Spacing.md)
            .padding(.vertical, Theme.Spacing.sm)
            .background(
                isSelected
                    ? Theme.Colors.peachyOrange
                    : Color.white.opacity(0.8)
            )
            .cornerRadius(Theme.CornerRadius.medium)
            .overlay(
                RoundedRectangle(cornerRadius: Theme.CornerRadius.medium)
                    .stroke(
                        isSelected ? Theme.Colors.peachyOrange : Color.clear,
                        lineWidth: 2
                    )
            )
        }
    }
}

// MARK: - Preview

struct AddTransactionView_Previews: PreviewProvider {
    static var previews: some View {
        AddTransactionView(onAdd: { _ in })
    }
}
