import '../../domain/entities/wheel_option.dart';

class WheelOptionModel extends WheelOption {
  const WheelOptionModel({
    required super.id,
    required super.option,
    required super.createdAt,
  });

  factory WheelOptionModel.fromJson(Map<String, dynamic> json) {
    return WheelOptionModel(
      id: json['id'] as String,
      option: json['option'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'option': option,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory WheelOptionModel.fromEntity(WheelOption option) {
    return WheelOptionModel(
      id: option.id,
      option: option.option,
      createdAt: option.createdAt,
    );
  }
}