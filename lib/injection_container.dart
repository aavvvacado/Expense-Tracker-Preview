import 'package:get_it/get_it.dart';
import 'features/expense_tracker/data/datasources/transaction_local_data_source.dart';
import 'features/expense_tracker/data/repositories/transaction_repository_impl.dart';
import 'features/expense_tracker/domain/repositories/transaction_repository.dart';
import 'features/expense_tracker/presentation/bloc/transaction_bloc.dart';
import 'features/expense_tracker/presentation/bloc/theme_cubit.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Bloc
  sl.registerFactory(() => TransactionBloc(repository: sl()));
  sl.registerFactory(() => ThemeCubit());

  // Repository
  sl.registerLazySingleton<TransactionRepository>(
    () => TransactionRepositoryImpl(localDataSource: sl()),
  );

  // Data Source
  sl.registerLazySingleton<TransactionLocalDataSource>(
    () => TransactionLocalDataSourceImpl(),
  );
}
