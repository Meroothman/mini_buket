import 'package:equatable/equatable.dart';
import '../../domain/entities/wheel_option.dart';

abstract class WheelState extends Equatable {
  const WheelState();

  @override
  List<Object?> get props => [];
}

class WheelInitial extends WheelState {}

class WheelLoading extends WheelState {}

class WheelLoaded extends WheelState {
  final List<WheelOption> options;
  final bool isSpinning;
  final int? selectedIndex;

  const WheelLoaded({
    required this.options,
    this.isSpinning = false,
    this.selectedIndex,
  });

  WheelLoaded copyWith({
    List<WheelOption>? options,
    bool? isSpinning,
    int? selectedIndex,
  }) {
    return WheelLoaded(
      options: options ?? this.options,
      isSpinning: isSpinning ?? this.isSpinning,
      selectedIndex: selectedIndex ?? this.selectedIndex,
    );
  }

  @override
  List<Object?> get props => [options, isSpinning, selectedIndex];
}

class WheelError extends WheelState {
  final String message;

  const WheelError(this.message);

  @override
  List<Object?> get props => [message];
}