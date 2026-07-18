import 'package:flutter/material.dart';

import '../models/expense.dart';
import '../theme/app_colors.dart';
import 'add_expense_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Stores all expenses
  List<Expense> expenses = [];

  // Calculates total spending
  double get totalSpending {
    double total = 0;

    for (var expense in expenses) {
      total += expense.amount;
    }

    return total;
  }

  // Add a new expense
  void addExpense(Expense expense) {
    setState(() {
      expenses.add(expense);
    });
  }

  // Delete an expense
  void deleteExpense(int index) {
    setState(() {
      expenses.removeAt(index);
    });
  }

  // Returns an icon based on category
  IconData getCategoryIcon(String category) {
    switch (category) {
      case "Food":
        return Icons.restaurant;

      case "Travel":
        return Icons.directions_bus;

      case "Shopping":
        return Icons.shopping_bag;

      default:
        return Icons.category;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Expense Tracker",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 0.5,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.only(top: 10),
        child: Column(
          children: [
            // Total Spending Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    const Text(
                      "Total Spending",
                      style: TextStyle(
                        color: AppColors.secondaryText,
                        fontSize: 16,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      "₹${totalSpending.toStringAsFixed(2)}",
                      style: const TextStyle(
                        fontSize: 34,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 10),

            // Expense List
            Expanded(
              child: expenses.isEmpty
                  ? const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.receipt_long,
                            size: 70,
                            color: AppColors.secondaryText,
                          ),

                          SizedBox(height: 16),

                          Text(
                            "No expenses yet",
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: 8),

                          Text(
                            "Tap + to add your first expense",
                            style: TextStyle(
                              color: AppColors.secondaryText,
                            ),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      itemCount: expenses.length,
                      itemBuilder: (context, index) {
                        final expense = expenses[index];

                        return Card(
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: AppColors.background,
                              child: Icon(
                                getCategoryIcon(expense.category),
                                color: AppColors.primary,
                              ),
                            ),

                            title: Text(
                              expense.category,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(height: 4),

                                Text(
                                  "₹${expense.amount.toStringAsFixed(2)}",
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.primary,
                                  ),
                                ),

                                const SizedBox(height: 4),

                                Text(
                                  "${expense.date.day}/${expense.date.month}/${expense.date.year}",
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: AppColors.secondaryText,
                                  ),
                                ),
                              ],
                            ),

                            trailing: IconButton(
                              icon: const Icon(
                                Icons.delete_outline,
                                color: AppColors.expense,
                              ),

                              onPressed: () async {
                                final shouldDelete =
                                    await showDialog<bool>(
                                  context: context,
                                  builder: (context) {
                                    return AlertDialog(
                                      title: const Text(
                                        "Delete Expense",
                                      ),

                                      content: const Text(
                                        "Are you sure you want to delete this expense?",
                                      ),

                                      actions: [
                                        TextButton(
                                          onPressed: () {
                                            Navigator.pop(
                                                context, false);
                                          },
                                          child:
                                              const Text("Cancel"),
                                        ),

                                        ElevatedButton(
                                          onPressed: () {
                                            Navigator.pop(
                                                context, true);
                                          },
                                          child:
                                              const Text("Delete"),
                                        ),
                                      ],
                                    );
                                  },
                                );

                                if (shouldDelete == true) {
                                  deleteExpense(index);
                                }
                              },
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),

        onPressed: () async {
          final expense = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AddExpenseScreen(),
            ),
          );

          if (expense != null) {
            addExpense(expense);
          }
        },
      ),
    );
  }
}