import 'package:equatable/equatable.dart';
import '../../domain/entities/bucket_task.dart';

abstract class BucketState extends Equatable {
  const BucketState();

  @override
  List<Object?> get props => [];
}

class BucketInitial extends BucketState {}

class BucketLoading extends BucketState {}

class BucketLoaded extends BucketState {
  final List<BucketTask> tasks;

  const BucketLoaded(this.tasks);

  @override
  List<Object?> get props => [tasks];
}

class BucketError extends BucketState {
  final String message;

  const BucketError(this.message);

  @override
  List<Object?> get props => [message];
}