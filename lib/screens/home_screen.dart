import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/expense_provider.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final titleController = TextEditingController();
  final amountController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ExpenseProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Expense Tracker")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: "Expense Title"),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: TextField(
              controller: amountController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Amount"),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              if (titleController.text.isEmpty ||
                  amountController.text.isEmpty) {
                return;
              }
              provider.addExpense(
                titleController.text,
                double.parse(amountController.text),
              );
              titleController.clear();
              amountController.clear();
            },
            child: const Text("Add Expense"),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: provider.expenses.length,
              itemBuilder: (context, index) {
                final expense = provider.expenses[index];
                return ListTile(
                  title: Text(expense.title),
                  trailing: Text("₹${expense.amount}"),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
