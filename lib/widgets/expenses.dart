import 'package:expensetracker/widgets/expenses_list/expenses_list.dart';
import 'package:expensetracker/widgets/new_expense.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:expensetracker/models/expense.dart';

class Expenses extends StatefulWidget {
  const Expenses({super.key});

  @override
  State<Expenses> createState() {
    return _Expenses();
  }
}

class _Expenses extends State<Expenses> {
  final List<Expense> _registeredExpenses = [
    Expense(
      title: "Swimming pool subscription",
      amount: 34.40,
      date: DateTime.now(),
      category: Category.leisure,
    ),
    Expense(
      title: "Flutter course",
      amount: 10.99,
      date: DateTime.now(),
      category: Category.work,
    ),
    Expense(
      title: "Trip to Georgia",
      amount: 400,
      date: DateTime.now(),
      category: Category.travel,
    ),
  ];

  void _openAddExpenseMenu() {
    showModalBottomSheet(
      context: context,
      isDismissible: false,
      builder: (ctx) {
        return NewExpense();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: <Widget>[
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: IconButton(
              style: IconButton.styleFrom(foregroundColor: Colors.white),
              onPressed: _openAddExpenseMenu,
              icon: Icon(Icons.add),
            ),
          ),
        ],
        title: Text(
          "Expense Tracker  💳",
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: 19,
            fontWeight: FontWeight.w600,
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 2, 78, 122),
      ),
      body: Column(
        children: [
          const Text("Chart"),
          Expanded(child: ExpensesList(expenses: _registeredExpenses)),
        ],
      ),
    );
  }
}
