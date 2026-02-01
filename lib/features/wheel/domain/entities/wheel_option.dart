import 'package:equatable/equatable.dart';

class WheelOption extends Equatable {
  final String id;
  final String option;
  final DateTime createdAt;

  const WheelOption({
    required this.id,
    required this.option,
    required this.createdAt,
  });

  WheelOption copyWith({
    String? id,
    String? option,
    DateTime? createdAt,
  }) {
    return WheelOption(
      id: id ?? this.id,
      option: option ?? this.option,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  List<Object?> get props => [id, option, createdAt];
}