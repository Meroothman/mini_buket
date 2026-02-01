import '../entities/wheel_option.dart';
import '../repositories/wheel_repository.dart';


class AddOption {
  final WheelRepository repository;

  AddOption(this.repository);

  Future<void> call(WheelOption option) async {
    await repository.addOption(option);
  }
}

