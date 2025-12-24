import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:expense_tracker/core/error/failures.dart';
import 'package:expense_tracker/features/expense_tracker/domain/entities/transaction.dart';
import 'package:expense_tracker/features/expense_tracker/domain/repositories/transaction_repository.dart';
import 'package:expense_tracker/features/expense_tracker/presentation/bloc/transaction_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockTransactionRepository extends Mock implements TransactionRepository {}

void main() {
  late TransactionBloc bloc;
  late MockTransactionRepository mockRepository;

  setUp(() {
    mockRepository = MockTransactionRepository();
    bloc = TransactionBloc(repository: mockRepository);
  });

  final tTransaction = Transaction(
    id: 1,
    title: 'Test',
    category: 'Test',
    amount: 100,
    date: DateTime.now(),
  );

  test('initial state should be TransactionInitial', () {
    expect(bloc.state, equals(TransactionInitial()));
  });

  blocTest<TransactionBloc, TransactionState>(
    'emits [TransactionLoading, TransactionLoaded] when data is gotten successfully',
    build: () {
      when(() => mockRepository.getTransactions())
          .thenAnswer((_) async => Right([tTransaction]));
      return bloc;
    },
    act: (bloc) => bloc.add(LoadTransactions()),
    expect: () => [
      TransactionLoading(),
      TransactionLoaded(
        transactions: [tTransaction],
        filteredTransactions: [tTransaction],
      ),
    ],
  );

  blocTest<TransactionBloc, TransactionState>(
    'emits [TransactionLoading, TransactionError] when getting data fails',
    build: () {
      when(() => mockRepository.getTransactions())
          .thenAnswer((_) async => const Left(ServerFailure('Server Failure')));
      return bloc;
    },
    act: (bloc) => bloc.add(LoadTransactions()),
    expect: () => [
      TransactionLoading(),
      const TransactionError('Server Failure'),
    ],
  );
}
