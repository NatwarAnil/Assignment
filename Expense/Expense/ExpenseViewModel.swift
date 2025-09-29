//
//  ExpenseViewModel.swift
//  Expense
//
//  Created by Natwar Anil on 29/09/25.
//

import Foundation
import Combine

import Foundation

struct ExpenseData: Identifiable {
    let id: String
    let title: String
    let amount: Double
    let date: Date
}


class ExpenseViewModel: ObservableObject {
    private let api: ExpenseAPIManagerProtocol

    @Published var expenses: [ExpenseData] = []

    init(api: ExpenseAPIManagerProtocol) {
        self.api = api
    }

    func loadExpenses() {
        api.fetchExpenses { [weak self] expenseArray, error in
            DispatchQueue.main.async {
                print("expenseArray = \(String(describing: expenseArray))")
                var expenseData: [ExpenseData] = []
                if let expenseArray = expenseArray {
                    for expense in expenseArray {
                        if let id = expense.expenseId as String?,
                           let title = expense.title as String?,
                           let date = expense.date as Date? {

                            let expense = ExpenseData(id: id, title: title, amount: expense.amount, date: date)
                            expenseData.append(expense)
                        }
                    }
                }
                print("ExpenseData = \(expenseData)")
                self?.expenses = expenseData
            }
        }
    }
}

extension DateFormatter {
    static let expenseDateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd MMM yyyy, HH:mm a"
        formatter.locale = Locale.current
        return formatter
    }()
}

