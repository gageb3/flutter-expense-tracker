import 'package:flutter/material.dart';
import 'package:expense_tracker/models/expense.dart';

// Represents ONE single expense item in the list
class ExpenseItem extends StatelessWidget {
  const ExpenseItem(this.expense, {super.key});

  final Expense expense; // The expense data this widget should display

  @override
  Widget build(BuildContext context) {
    return Card(
      // A "Card" gives a nice material look with shadow
      child: Padding(
        // Add spacing inside the card
        padding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 16,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start, // Align text left
          children: [
            // Expense title (e.g., "Cinema")
            Text(expense.title),

            const SizedBox(height: 6), // Small vertical spacing

            // Row for amount, category icon, and date
            Row(
              children: [
                // Show expense amount with 2 decimal places
                Text('\$${expense.amount.toStringAsFixed(2)}'),

                const Spacer(), // Pushes the next row to the far right

                Row(
                  children: [
                    // Show an icon based on the category
                    Icon(categoryIcons[expense.category]),
                    const SizedBox(width: 8),

                    // Show the formatted date (you’ll fix this later)
                    Text(expense.date.toString()),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
