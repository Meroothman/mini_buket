import '../../domain/entities/bucket_task.dart';

class BucketTaskModel extends BucketTask {
  const BucketTaskModel({
    required super.id,
    required super.task,
    required super.done,
    required super.createdAt,
  });

  factory BucketTaskModel.fromJson(Map<String, dynamic> json) {
    return BucketTaskModel(
      id: json['id'] as String,
      task: json['task'] as String,
      done: json['done'] as bool,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'task': task,
      'done': done,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory BucketTaskModel.fromEntity(BucketTask task) {
    return BucketTaskModel(
      id: task.id,
      task: task.task,
      done: task.done,
      createdAt: task.createdAt,
    );
  }
}