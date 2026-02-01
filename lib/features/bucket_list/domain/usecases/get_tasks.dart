
import '../entities/bucket_task.dart';
import '../repositories/bucket_repository.dart';
class AddTask {
  final BucketRepository repository;

  AddTask(this.repository);

  Future<void> call(BucketTask task) async {
    await repository.addTask(task);
  }
}