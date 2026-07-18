import 'package:flutter/material.dart';

import '../models/expense.dart';

class AddExpenseScreen extends StatefulWidget {
  const AddExpenseScreen({super.key});

  @override
  State<AddExpenseScreen> createState() =>
      _AddExpenseScreenState();
}

class _AddExpenseScreenState
    extends State<AddExpenseScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController amountController =
      TextEditingController();

  String selectedCategory = "Food";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Add Expense",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Form(
          key: _formKey,

          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.stretch,

            children: [
              TextFormField(
                controller: amountController,

                keyboardType:
                    TextInputType.number,

                decoration: const InputDecoration(
                  labelText: "Amount",
                  prefixText: "₹ ",
                ),

                validator: (value) {
                  if (value == null ||
                      value.trim().isEmpty) {
                    return "Please enter an amount.";
                  }

                  if (double.tryParse(value) ==
                      null) {
                    return "Enter a valid number.";
                  }

                  return null;
                },
              ),

              const SizedBox(height: 20),

              DropdownButtonFormField<String>(
                value: selectedCategory,

                decoration: const InputDecoration(
                  labelText: "Category",
                ),

                items: const [
                  DropdownMenuItem(
                    value: "Food",
                    child: Text("Food"),
                  ),

                  DropdownMenuItem(
                    value: "Travel",
                    child: Text("Travel"),
                  ),

                  DropdownMenuItem(
                    value: "Shopping",
                    child: Text("Shopping"),
                  ),

                  DropdownMenuItem(
                    value: "Other",
                    child: Text("Other"),
                  ),
                ],

                onChanged: (value) {
                  setState(() {
                    selectedCategory = value!;
                  });
                },
              ),

              const SizedBox(height: 35),

              SizedBox(
                height: 55,

                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!
                        .validate()) {
                      final expense = Expense(
                        category: selectedCategory,
                        amount: double.parse(
                          amountController.text,
                        ),
                        date: DateTime.now(),
                      );

                      Navigator.pop(
                        context,
                        expense,
                      );
                    }
                  },

                  child: const Text(
                    "Save Expense",
                    style: TextStyle(
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}