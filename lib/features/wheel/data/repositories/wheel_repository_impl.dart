import '../../domain/entities/wheel_option.dart';
import '../../domain/repositories/wheel_repository.dart';
import '../datasources/wheel_local_datasource.dart';
import '../models/wheel_option_model.dart';

class WheelRepositoryImpl implements WheelRepository {
  final WheelLocalDataSource localDataSource;

  WheelRepositoryImpl(this.localDataSource);

  @override
  Future<List<WheelOption>> getOptions() async {
    return await localDataSource.getOptions();
  }

  @override
  Future<void> addOption(WheelOption option) async {
    final options = await localDataSource.getOptions();
    options.add(WheelOptionModel.fromEntity(option));
    await localDataSource.saveOptions(options);
  }

  @override
  Future<void> clearOptions() async {
    await localDataSource.saveOptions([]);
  }
}