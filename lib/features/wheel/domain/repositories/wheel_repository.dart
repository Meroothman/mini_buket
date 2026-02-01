import '../entities/wheel_option.dart';

abstract class WheelRepository {
  Future<List<WheelOption>> getOptions();
  Future<void> addOption(WheelOption option);
  Future<void> clearOptions();
}