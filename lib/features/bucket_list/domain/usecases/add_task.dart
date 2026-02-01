import '../entities/bucket_task.dart';
import '../repositories/bucket_repository.dart';

class GetTasks {
  final BucketRepository repository;

  GetTasks(this.repository);

  Future<List<BucketTask>> call() async {
    return await repository.getTasks();
  }
}





