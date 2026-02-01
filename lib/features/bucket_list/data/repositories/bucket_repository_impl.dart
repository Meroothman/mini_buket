import '../../domain/entities/bucket_task.dart';
import '../../domain/repositories/bucket_repository.dart';
import '../datasources/bucket_local_datasource.dart';
import '../models/bucket_task_model.dart';

class BucketRepositoryImpl implements BucketRepository {
  final BucketLocalDataSource localDataSource;

  BucketRepositoryImpl(this.localDataSource);

  @override
  Future<List<BucketTask>> getTasks() async {
    return await localDataSource.getTasks();
  }

  @override
  Future<void> addTask(BucketTask task) async {
    final tasks = await localDataSource.getTasks();
    tasks.add(BucketTaskModel.fromEntity(task));
    await localDataSource.saveTasks(tasks);
  }

  @override
  Future<void> toggleTask(String id) async {
    final tasks = await localDataSource.getTasks();
    final index = tasks.indexWhere((task) => task.id == id);
    if (index != -1) {
      final task = tasks[index];
      tasks[index] = BucketTaskModel(
        id: task.id,
        task: task.task,
        done: !task.done,
        createdAt: task.createdAt,
      );
      await localDataSource.saveTasks(tasks);
    }
  }

  @override
  Future<void> deleteTask(String id) async {
    final tasks = await localDataSource.getTasks();
    tasks.removeWhere((task) => task.id == id);
    await localDataSource.saveTasks(tasks);
  }
}