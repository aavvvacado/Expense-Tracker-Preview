part of 'transaction_bloc.dart';

abstract class TransactionState extends Equatable {
  const TransactionState();
  @override
  List<Object> get props => [];
}

class TransactionInitial extends TransactionState {}

class TransactionLoading extends TransactionState {}

class TransactionLoaded extends TransactionState {
  final List<Transaction> transactions;
  final List<Transaction> filteredTransactions;
  final String searchQuery;

  const TransactionLoaded({
    required this.transactions,
    this.filteredTransactions = const [],
    this.searchQuery = '',
  });

  @override
  List<Object> get props => [transactions, filteredTransactions, searchQuery];
}

class TransactionError extends TransactionState {
  final String message;
  const TransactionError(this.message);
  @override
  List<Object> get props => [message];
}
