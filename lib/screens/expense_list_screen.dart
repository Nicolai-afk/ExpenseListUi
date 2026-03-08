import 'package:flutter/material.dart';
import '../models/expense.dart';
import '../widgets/expense_item.dart';
import '../widgets/empty_state.dart';

class ExpenseListScreen extends StatefulWidget {
  const ExpenseListScreen({super.key});

  @override
  State<ExpenseListScreen> createState() => _ExpenseListScreenState();
}

class _ExpenseListScreenState extends State<ExpenseListScreen> {
  // Toggle this to false to see the empty state
  bool _showExpenses = true;

  final List<Expense> _expenses = [
    Expense(
      id: '1',
      title: 'Grocery Run',
      amount: 7000,
      date: DateTime(2025, 3, 1),
      category: ExpenseCategory.food,
    ),
    Expense(
      id: '2',
      title: 'Monthly Bus Pass',
      amount: 1500,
      date: DateTime(2025, 3, 3),
      category: ExpenseCategory.transport,
    ),
    Expense(
      id: '3',
      title: 'New Sneakers',
      amount: 6000,
      date: DateTime(2025, 3, 5),
      category: ExpenseCategory.shopping,
    ),
    Expense(
      id: '4',
      title: 'Doctor Visit',
      amount: 3000,
      date: DateTime(2025, 3, 7),
      category: ExpenseCategory.health,
    ),
    Expense(
      id: '5',
      title: 'Cinema Night',
      amount: 550,
      date: DateTime(2025, 3, 10),
      category: ExpenseCategory.entertainment,
    ),
    Expense(
      id: '6',
      title: 'Coffee & Pastries',
      amount: 500,
      date: DateTime(2025, 3, 12),
      category: ExpenseCategory.food,
    ),
  ];

  List<Expense> get _activeExpenses => _showExpenses ? _expenses : [];

  double get _totalAmount =>
      _activeExpenses.fold(0, (sum, e) => sum + e.amount);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        title: const Text(
          'My Expenses',
          style: TextStyle(
            color: Color(0xFF1A1A2E),
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        actions: [
          // Toggle button to demonstrate empty state
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: TextButton.icon(
              onPressed: () => setState(() => _showExpenses = !_showExpenses),
              icon: Icon(
                _showExpenses ? Icons.visibility_off : Icons.visibility,
                size: 18,
                color: Colors.indigo,
              ),
              label: Text(
                _showExpenses ? 'Empty' : 'Show List',
                style: const TextStyle(color: Colors.indigo, fontSize: 13),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Summary Card
          if (_activeExpenses.isNotEmpty)
            _buildSummaryCard(),

          // List or Empty State
          Expanded(
            child: _activeExpenses.isEmpty
                ? const EmptyState()
                : ListView.separated(
                    padding: const EdgeInsets.only(top: 12, bottom: 100),
                    itemCount: _activeExpenses.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 0),
                    itemBuilder: (context, index) {
                      return ExpenseItem(expense: _activeExpenses[index]);
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Add expense — not yet implemented'),
              behavior: SnackBarBehavior.floating,
            ),
          );
        },
        backgroundColor: Colors.indigo,
        shape: const CircleBorder(),
        child: const Icon(Icons.add, color: Colors.white, size: 28),
      ),
    );
  }

  Widget _buildSummaryCard() {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 4),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF3F51B5), Color(0xFF5C6BC0)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.indigo.withValues(alpha: 0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Total Spent',
                style: TextStyle(color: Colors.white70, fontSize: 13),
              ),
              const SizedBox(height: 4),
              Text(
                '₱${_totalAmount.toStringAsFixed(2)}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Text(
                'Transactions',
                style: TextStyle(color: Colors.white70, fontSize: 13),
              ),
              const SizedBox(height: 4),
              Text(
                '${_activeExpenses.length}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}