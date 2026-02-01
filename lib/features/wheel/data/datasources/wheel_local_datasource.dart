import 'package:hive_flutter/hive_flutter.dart';
import '../models/wheel_option_model.dart';

abstract class WheelLocalDataSource {
  Future<List<WheelOptionModel>> getOptions();
  Future<void> saveOptions(List<WheelOptionModel> options);
}

class WheelLocalDataSourceImpl implements WheelLocalDataSource {
  final Box _box;

  WheelLocalDataSourceImpl(this._box);

  @override
  Future<List<WheelOptionModel>> getOptions() async {
    final data = _box.get('options', defaultValue: []);
    if (data is List) {
      return data.map((item) {
        if (item is Map) {
          final jsonMap = Map<String, dynamic>.from(item );
          return WheelOptionModel.fromJson(jsonMap);
        }
        return WheelOptionModel(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          option: item.toString(),
          createdAt: DateTime.now(),
        );
      }).toList();
    }
    return [];
  }

  @override
  Future<void> saveOptions(List<WheelOptionModel> options) async {
    final jsonList = options.map((option) => option.toJson()).toList();
    await _box.put('options', jsonList);
  }
}