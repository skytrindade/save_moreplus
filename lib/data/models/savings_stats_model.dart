import 'transaction_model.dart';

class SavingsStatsModel {
  final double dailySavings;
  final double weeklySavings;
  final double monthlySavings;
  final DateTime lastUpdated;

  SavingsStatsModel({
    required this.dailySavings,
    required this.weeklySavings,
    required this.monthlySavings,
    required this.lastUpdated,
  });

  factory SavingsStatsModel.fromTransactions(List<TransactionModel> transactions) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final weekAgo = today.subtract(Duration(days: 7));
    final monthAgo = DateTime(now.year, now.month - 1, now.day);

    double dailyAmount = 0.0;
    double weeklyAmount = 0.0;
    double monthlyAmount = 0.0;

    for (var transaction in transactions) {
      final transactionDate = DateTime(
        transaction.transactionDate.year,
        transaction.transactionDate.month,
        transaction.transactionDate.day,
      );

      final amount = transaction.type == TransactionType.deposit 
          ? transaction.amount 
          : -transaction.amount;

      if (transactionDate.isAtSameMomentAs(today)) {
        dailyAmount += amount;
      }
      
      if (transactionDate.isAfter(weekAgo)) {
        weeklyAmount += amount;
      }
      
      if (transactionDate.isAfter(monthAgo)) {
        monthlyAmount += amount;
      }
    }

    return SavingsStatsModel(
      dailySavings: dailyAmount,
      weeklySavings: weeklyAmount,
      monthlySavings: monthlyAmount,
      lastUpdated: now,
    );
  }
}
