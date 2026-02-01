import '../entities/wheel_option.dart';
import '../repositories/wheel_repository.dart';

class GetOptions {
  final WheelRepository repository;

  GetOptions(this.repository);

  Future<List<WheelOption>> call() async {
    return await repository.getOptions();
  }
}
