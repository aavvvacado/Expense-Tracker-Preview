import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../domain/entities/transaction.dart';
import '../../domain/repositories/transaction_repository.dart';

part 'transaction_event.dart';
part 'transaction_state.dart';

class TransactionBloc extends Bloc<TransactionEvent, TransactionState> {
  final TransactionRepository repository;

  TransactionBloc({required this.repository}) : super(TransactionInitial()) {
    on<LoadTransactions>(_onLoadTransactions);
    on<SearchTransactions>(_onSearchTransactions);
    on<AddTransaction>(_onAddTransaction);
  }

  Future<void> _onLoadTransactions(
    LoadTransactions event,
    Emitter<TransactionState> emit,
  ) async {
    emit(TransactionLoading());
    final result = await repository.getTransactions();
    result.fold(
      (failure) => emit(TransactionError(failure.message)),
      (transactions) => emit(TransactionLoaded(
        transactions: transactions,
        filteredTransactions: transactions,
      )),
    );
  }

  void _onSearchTransactions(
    SearchTransactions event,
    Emitter<TransactionState> emit,
  ) {
    if (state is TransactionLoaded) {
      final currentState = state as TransactionLoaded;
      final query = event.query.toLowerCase();
      
      final filtered = currentState.transactions.where((t) {
        return t.title.toLowerCase().contains(query);
      }).toList();

      emit(TransactionLoaded(
        transactions: currentState.transactions,
        filteredTransactions: filtered,
        searchQuery: event.query,
      ));
    }
  }

  void _onAddTransaction(
    AddTransaction event,
    Emitter<TransactionState> emit,
  ) {
    if (state is TransactionLoaded) {
      final currentState = state as TransactionLoaded;
      final updatedList = List<Transaction>.from(currentState.transactions)
        ..insert(0, event.transaction);
      
      final query = currentState.searchQuery.toLowerCase();
      final filtered = updatedList.where((t) {
        return t.title.toLowerCase().contains(query);
      }).toList();

      emit(TransactionLoaded(
        transactions: updatedList,
        filteredTransactions: filtered,
        searchQuery: currentState.searchQuery,
      ));
    }
  }
}
