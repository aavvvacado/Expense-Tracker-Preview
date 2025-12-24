import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  final String message;
  const Failure(this.message);

  @override
  List<Object> get props => [message];
}

class ServerFailure extends Failure {
  const ServerFailure(super.message);
}

class CacheFailure extends Failure {
  const CacheFailure(super.message);
}

class DataCorruptFailure extends Failure {
  const DataCorruptFailure([super.message = 'Data is corrupted or invalid']);
}

class EmptyDataFailure extends Failure {
  const EmptyDataFailure([super.message = 'No data found']);
}
