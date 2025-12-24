import 'package:expense_tracker/features/expense_tracker/domain/entities/transaction.dart';
import 'package:expense_tracker/features/expense_tracker/presentation/widgets/transaction_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('TransactionItem displays correct info', (WidgetTester tester) async {
    // Arrange
    final transaction = Transaction(
      id: 1,
      title: 'Coffee',
      category: 'Food',
      amount: -5.0,
      date: DateTime(2025, 1, 1),
    );

    // Act
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: TransactionItem(transaction: transaction),
        ),
      ),
    );

    // Assert
    expect(find.text('Coffee'), findsOneWidget);
    expect(find.text('Food'), findsOneWidget);
    // Note: Formatted amount depends on locale, assumed default en_US format in implementation '$'
    // Actually the implementation uses NumberFormat.currency(symbol: '$').format
    // -5.0 -> -$5.00
    expect(find.text('-\$5.00'), findsOneWidget); 
    
    // Check for Icon (Expense -> arrow_downward)
    expect(find.byIcon(Icons.arrow_downward), findsOneWidget);
  });
}
