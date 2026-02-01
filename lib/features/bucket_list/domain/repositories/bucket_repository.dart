import '../entities/bucket_task.dart';

abstract class BucketRepository {
  Future<List<BucketTask>> getTasks();
  Future<void> addTask(BucketTask task);
  Future<void> toggleTask(String id);
  Future<void> deleteTask(String id);
}