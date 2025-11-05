//
//  MonthlyCalendarView.swift
//  MoneyBee
//
//  Monthly calendar with spending indicators
//

import SwiftUI

struct MonthlyCalendarView: View {

    @Binding var selectedDate: Date
    let hasTransactions: (Date) -> Bool

    @State private var currentMonth: Date = Date()

    private let calendar = Calendar.current
    private let weekDays = ["S", "M", "T", "W", "T", "F", "S"]

    var body: some View {
        VStack(spacing: Theme.Spacing.md) {
            // Month Header
            HStack {
                Button(action: previousMonth) {
                    Image(systemName: "chevron.left")
                        .foregroundColor(Theme.Colors.peachyOrange)
                        .font(.system(size: 16, weight: .semibold))
                }

                Spacer()

                Text(monthYearString)
                    .font(.concertOne(20))
                    .foregroundColor(Theme.Colors.darkText)

                Spacer()

                Button(action: nextMonth) {
                    Image(systemName: "chevron.right")
                        .foregroundColor(Theme.Colors.peachyOrange)
                        .font(.system(size: 16, weight: .semibold))
                }
            }
            .padding(.horizontal, Theme.Spacing.lg)
            .padding(.top, Theme.Spacing.md)

            // Weekday Headers
            HStack(spacing: 0) {
                ForEach(weekDays, id: \.self) { day in
                    Text(day)
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(Theme.Colors.lightText)
                        .frame(maxWidth: .infinity)
                }
            }
            .padding(.horizontal, Theme.Spacing.lg)

            // Calendar Grid
            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 8), count: 7), spacing: 12) {
                ForEach(daysInMonth, id: \.self) { date in
                    if let date = date {
                        DayCell(
                            date: date,
                            isSelected: calendar.isDate(date, inSameDayAs: selectedDate),
                            isToday: calendar.isDateInToday(date),
                            hasTransactions: hasTransactions(date),
                            onTap: {
                                selectedDate = date
                            }
                        )
                    } else {
                        // Empty cell for padding
                        Color.clear
                            .frame(height: 44)
                    }
                }
            }
            .padding(.horizontal, Theme.Spacing.lg)
            .padding(.bottom, Theme.Spacing.md)
        }
        .cardStyle()
    }

    // MARK: - Computed Properties

    private var monthYearString: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMMM yyyy"
        return formatter.string(from: currentMonth)
    }

    private var daysInMonth: [Date?] {
        guard let monthInterval = calendar.dateInterval(of: .month, for: currentMonth),
              let monthFirstWeek = calendar.dateInterval(of: .weekOfMonth, for: monthInterval.start) else {
            return []
        }

        let startDate = monthFirstWeek.start
        var days: [Date?] = []

        // Get all days to display (including padding)
        for dayOffset in 0..<42 { // 6 weeks max
            let date = calendar.date(byAdding: .day, value: dayOffset, to: startDate)!

            if calendar.isDate(date, equalTo: currentMonth, toGranularity: .month) {
                days.append(date)
            } else if days.isEmpty || days.last != nil {
                // Add padding before or between
                days.append(nil)
            } else {
                // Stop after month ends
                break
            }
        }

        return days
    }

    // MARK: - Actions

    private func previousMonth() {
        withAnimation {
            currentMonth = calendar.date(byAdding: .month, value: -1, to: currentMonth) ?? currentMonth
        }
    }

    private func nextMonth() {
        withAnimation {
            currentMonth = calendar.date(byAdding: .month, value: 1, to: currentMonth) ?? currentMonth
        }
    }
}

// MARK: - Day Cell

struct DayCell: View {

    let date: Date
    let isSelected: Bool
    let isToday: Bool
    let hasTransactions: Bool
    let onTap: () -> Void

    private let calendar = Calendar.current

    var body: some View {
        Button(action: onTap) {
            VStack(spacing: 4) {
                Text("\(calendar.component(.day, from: date))")
                    .font(.system(size: 16, weight: isToday ? .bold : .regular))
                    .foregroundColor(textColor)
                    .frame(width: 44, height: 44)
                    .background(backgroundColor)
                    .cornerRadius(Theme.CornerRadius.medium)

                // Transaction indicator dot
                Circle()
                    .fill(hasTransactions ? Theme.Colors.peachyOrange : Color.clear)
                    .frame(width: 6, height: 6)
            }
        }
    }

    private var backgroundColor: Color {
        if isSelected {
            return Theme.Colors.peachyOrange
        } else if isToday {
            return Theme.Colors.peachyOrange.opacity(0.2)
        } else {
            return Color.clear
        }
    }

    private var textColor: Color {
        if isSelected {
            return .white
        } else {
            return Theme.Colors.darkText
        }
    }
}

// MARK: - Preview

struct MonthlyCalendarView_Previews: PreviewProvider {
    static var previews: some View {
        MonthlyCalendarView(
            selectedDate: .constant(Date()),
            hasTransactions: { _ in Bool.random() }
        )
        .padding()
        .background(Theme.Colors.creamBackground)
        .previewLayout(.sizeThatFits)
    }
}
