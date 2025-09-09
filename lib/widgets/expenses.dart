import 'package:flutter/material.dart';
import 'package:expense_tracker/models/expense.dart';
import 'package:expense_tracker/widgets/expenses_list/expenses_list.dart';
import 'package:expense_tracker/widgets/new_expense.dart';
// Import Flutter’s Material library (widgets, themes, Scaffold, etc.)

// This is the main widget for your Expenses screen.
// It's a StatefulWidget because the list of expenses can change (add/remove).
class Expenses extends StatefulWidget {
  const Expenses({super.key}); // Constructor (super.key passes the key to the parent class)

  @override
  State<Expenses> createState() {
    // This tells Flutter what State object to use for this widget
    return _ExpensesState();
  }
}

// The private State class that holds the "mutable" state for Expenses
class _ExpensesState extends State<Expenses> {
  // A hard-coded list of example expenses (so you see something on screen right away)
  final List<Expense> _registeredExpenses = [
    Expense(
      title: 'Flutter Course',
      amount: 19.99,
      date: DateTime.now(),
      category: Category.work,
    ),
    Expense(
      title: 'Cinema',
      amount: 15.69,
      date: DateTime.now(),
      category: Category.leisure,
    ),
  ];

  // This function shows a bottom sheet overlay (slide-up modal)
  // Later, you’ll use this to input a new expense
  void _openAddExpenseOverlay() {
    showModalBottomSheet(
      context: context,
      builder: (ctx) => const NewExpense(),
    );
  }

  @override
  Widget build(BuildContext context) {
    // The build method describes what should be displayed on screen
    return Scaffold(
      // Scaffold gives you a basic page structure (AppBar + body)
      appBar: AppBar(
        title: const Text('Flutter Expense Tracker'),
        actions: [
          // "Add" button in the top-right corner of the app bar
          IconButton(
            onPressed: _openAddExpenseOverlay, // Calls the overlay function above
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: Column(
        children: [
          // Placeholder for a chart widget (will come later)
          const Text('The chart'),

          // Expanded takes all remaining space below "The chart"
          // It contains the list of expenses
          Expanded(
            child: ExpensesList(expenses: _registeredExpenses),
          ),
        ],
      ),
    );
  }
}
