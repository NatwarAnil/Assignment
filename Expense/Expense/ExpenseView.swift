//
//  ContentView.swift
//  Expense
//
//  Created by Natwar Anil on 29/09/25.
//

import SwiftUI

struct ExpenseView: View {
    @StateObject var viewModel = ExpenseViewModel(api: ExpenseDataAPI())
    
    var body: some View {
        ZStack {
            List(viewModel.expenses) { expense in
                VStack(alignment: .leading, spacing: 10) {
                    Text("Expense = \(expense.title)")
                       
                    
                    
                    Text("Amount = \(expense.amount, specifier: "%.2f")")
                    
                    Text("Date = \(expense.date, formatter: DateFormatter.expenseDateFormatter)")
                }
                
            }
        }
        .navigationTitle(Text("Expenses"))
        .onAppear {
            viewModel.loadExpenses()
        }
    }
}

#Preview {
    ExpenseView()
}
