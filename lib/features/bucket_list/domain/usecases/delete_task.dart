

import '../repositories/bucket_repository.dart';

class DeleteTask {
  final BucketRepository repository;

  DeleteTask(this.repository);

  Future<void> call(String id) async {
    await repository.deleteTask(id);
  }
}