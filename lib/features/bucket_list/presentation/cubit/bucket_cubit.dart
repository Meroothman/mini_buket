import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/bucket_task.dart';
import '../../domain/usecases/add_task.dart';
import '../../domain/usecases/delete_task.dart';
import '../../domain/usecases/get_tasks.dart';
import '../../domain/usecases/toggle_task.dart';
import 'bucket_state.dart';

class BucketCubit extends Cubit<BucketState> {
  final GetTasks getTasks;
  final AddTask addTask;
  final ToggleTask toggleTask;
  final DeleteTask deleteTask;

  BucketCubit({
    required this.getTasks,
    required this.addTask,
    required this.toggleTask,
    required this.deleteTask,
  }) : super(BucketInitial());

  Future<void> loadTasks() async {
    try {
      emit(BucketLoading());
      final tasks = await getTasks();
      emit(BucketLoaded(tasks));
    } catch (e) {
      emit(BucketError(e.toString()));
    }
  }

  Future<void> createTask(String taskText) async {
    try {
      final task = BucketTask(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        task: taskText,
        done: false,
        createdAt: DateTime.now(),
      );
      await addTask(task);
      await loadTasks();
    } catch (e) {
      emit(BucketError(e.toString()));
    }
  }

  Future<void> toggleTaskStatus(String id) async {
    try {
      await toggleTask(id);
      await loadTasks();
    } catch (e) {
      emit(BucketError(e.toString()));
    }
  }

  Future<void> removeTask(String id) async {
    try {
      await deleteTask(id);
      await loadTasks();
    } catch (e) {
      emit(BucketError(e.toString()));
    }
  }
}