import 'package:expense_tracker/widgets/expenses_list/expense_item.dart';
import 'package:flutter/material.dart';
import 'package:expense_tracker/models/expense.dart';

// A stateless widget that shows a scrollable list of expenses
class ExpensesList extends StatelessWidget {
  const ExpensesList({super.key, required this.expenses});

  final List<Expense> expenses; // The list of expenses passed in from Expenses

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: expenses.length, // Tells Flutter how many items to render
      itemBuilder: (ctx, index) =>
          // For each expense, create an ExpenseItem widget
          ExpenseItem(expenses[index]),
    );
  }
}
