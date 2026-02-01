import '../repositories/bucket_repository.dart';



class ToggleTask {
  final BucketRepository repository;

  ToggleTask(this.repository);

  Future<void> call(String id) async {
    await repository.toggleTask(id);
  }
}