class Expense {
  final String id;
  final String title;
  final double amount;
  final DateTime date;
  final ExpenseCategory category;

  Expense({
    required this.id,
    required this.title,
    required this.amount,
    required this.date,
    required this.category,
  });

  String get formattedDate {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    return '${months[date.month - 1]} ${date.day}';
  }

  String get formattedAmount => '₱${amount.toStringAsFixed(2)}';
}

enum ExpenseCategory {
  food,
  transport,
  shopping,
  health,
  entertainment,
  other,
}

extension ExpenseCategoryExtension on ExpenseCategory {
  String get label {
    switch (this) {
      case ExpenseCategory.food:       return 'Food';
      case ExpenseCategory.transport:  return 'Transport';
      case ExpenseCategory.shopping:   return 'Shopping';
      case ExpenseCategory.health:     return 'Health';
      case ExpenseCategory.entertainment: return 'Entertainment';
      case ExpenseCategory.other:      return 'Other';
    }
  }

  String get emoji {
    switch (this) {
      case ExpenseCategory.food:       return '🍔';
      case ExpenseCategory.transport:  return '🚌';
      case ExpenseCategory.shopping:   return '🛍️';
      case ExpenseCategory.health:     return '💊';
      case ExpenseCategory.entertainment: return '🎬';
      case ExpenseCategory.other:      return '📦';
    }
  }
}