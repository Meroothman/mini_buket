import '../repositories/wheel_repository.dart';

class ClearOptions {
  final WheelRepository repository;

  ClearOptions(this.repository);

  Future<void> call() async {
    await repository.clearOptions();
  }
}