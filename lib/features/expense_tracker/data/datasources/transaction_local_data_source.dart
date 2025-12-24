import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/transaction_model.dart';
import '../../../../core/error/failures.dart';

abstract class TransactionLocalDataSource {
  Future<List<TransactionModel>> getTransactions();
}

class TransactionLocalDataSourceImpl implements TransactionLocalDataSource {
  @override
  Future<List<TransactionModel>> getTransactions() async {
    try {
      // Simulate API delay
      await Future.delayed(const Duration(seconds: 1, milliseconds: 500));
      
      final String response = await rootBundle.loadString('assets/transactions.json');
      
      if (response.isEmpty) {
        throw const EmptyDataFailure();
      }

      final List<dynamic> data = json.decode(response);
      
      if (data.isEmpty) {
        throw const EmptyDataFailure();
      }
      
      return data.map((json) => TransactionModel.fromJson(json)).toList();
    } on FormatException {
       throw const DataCorruptFailure();
    } on EmptyDataFailure {
      rethrow;
    } catch (e) {
      throw const CacheFailure('Failed to load transactions');
    }
  }
}
