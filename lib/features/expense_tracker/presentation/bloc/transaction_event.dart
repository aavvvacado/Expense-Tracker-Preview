part of 'transaction_bloc.dart';

abstract class TransactionEvent extends Equatable {
  const TransactionEvent();
  @override
  List<Object> get props => [];
}

class LoadTransactions extends TransactionEvent {}

class SearchTransactions extends TransactionEvent {
  final String query;
  const SearchTransactions(this.query);
  @override
  List<Object> get props => [query];
}

class AddTransaction extends TransactionEvent {
  final Transaction transaction;
  const AddTransaction(this.transaction);
  @override
  List<Object> get props => [transaction];
}
