import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/transaction.dart';
import '../../domain/repositories/transaction_repository.dart';
import '../datasources/transaction_local_data_source.dart';

class TransactionRepositoryImpl implements TransactionRepository {
  final TransactionLocalDataSource localDataSource;

  TransactionRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, List<Transaction>>> getTransactions() async {
    try {
      final localData = await localDataSource.getTransactions();
      return Right(localData);
    } on Failure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(const CacheFailure('Unexpected error occurred'));
    }
  }
}
