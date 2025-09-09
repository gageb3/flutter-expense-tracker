import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import 'package:intl/intl.dart'; 

// A formatter to display dates in MM/DD/YYYY format
final formatter = DateFormat.yMd();

// Importing the 'uuid' package, which helps us generate unique IDs
const uuid = Uuid(); 

// An enum is like a fixed list of options (only these are allowed)
enum Category {
  food,
  travel,
  leisure,
  work
}

// A map linking categories to icons (so you don’t hardcode in multiple places)
const categoryIcons = {
  Category.food: Icons.lunch_dining,
  Category.travel: Icons.flight_takeoff,
  Category.leisure: Icons.movie,
  Category.work: Icons.work,
};

// The Expense model (data blueprint)
class Expense {
  // Constructor with named parameters.
  // 'required' means you must pass these values in when creating an Expense.
  Expense({
    required this.title,
    required this.amount,
    required this.date,
    required this.category,
  }) : id = uuid.v4(); // Automatically assign a unique ID

  final String id;        // Unique identifier for the expense
  final String title;     // Short description (e.g., "Dinner", "Train ticket")
  final double amount;    // How much the expense cost
  final DateTime date;    // When the expense happened
  final Category category; // Which category the expense belongs to

  // Getter method to format the date whenever we need it
  String get formattedDate {
    return formatter.format(date);  
  }
}
