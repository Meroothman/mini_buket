import 'package:equatable/equatable.dart';

class BucketTask extends Equatable {
  final String id;
  final String task;
  final bool done;
  final DateTime createdAt;

  const BucketTask({
    required this.id,
    required this.task,
    required this.done,
    required this.createdAt,
  });

  BucketTask copyWith({
    String? id,
    String? task,
    bool? done,
    DateTime? createdAt,
  }) {
    return BucketTask(
      id: id ?? this.id,
      task: task ?? this.task,
      done: done ?? this.done,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  List<Object?> get props => [id, task, done, createdAt];
}