import 'package:hive_flutter/hive_flutter.dart';
import '../models/bucket_task_model.dart';

abstract class BucketLocalDataSource {
  Future<List<BucketTaskModel>> getTasks();
  Future<void> saveTasks(List<BucketTaskModel> tasks);
}

class BucketLocalDataSourceImpl implements BucketLocalDataSource {
  final Box _box;

  BucketLocalDataSourceImpl(this._box);

  @override
  Future<List<BucketTaskModel>> getTasks() async {
    final data = _box.get('tasks', defaultValue: []);
    if (data is List) {
      return data.map((item) {
        if (item is Map) {
          // Convert Map to Map<String, dynamic>
          final jsonMap = Map<String, dynamic>.from(item);
          return BucketTaskModel.fromJson(jsonMap);
        }
        // Handle legacy data format
        return BucketTaskModel(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          task: item.toString(),
          done: false,
          createdAt: DateTime.now(),
        );
      }).toList();
    }
    return [];
  }

  @override
  Future<void> saveTasks(List<BucketTaskModel> tasks) async {
    final jsonList = tasks.map((task) => task.toJson()).toList();
    await _box.put('tasks', jsonList);
  }
}