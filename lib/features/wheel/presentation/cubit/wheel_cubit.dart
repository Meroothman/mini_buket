import 'dart:async';
import 'dart:math';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/wheel_option.dart';
import '../../domain/usecases/add_option.dart';
import '../../domain/usecases/clear_options.dart';
import '../../domain/usecases/get_options.dart';
import 'wheel_state.dart';

class WheelCubit extends Cubit<WheelState> {
  final GetOptions getOptions;
  final AddOption addOption;
  final ClearOptions clearOptions;

  WheelCubit({
    required this.getOptions,
    required this.addOption,
    required this.clearOptions,
  }) : super(WheelInitial());

  Future<void> loadOptions() async {
    try {
      emit(WheelLoading());
      final options = await getOptions();
      emit(WheelLoaded(options: options));
    } catch (e) {
      emit(WheelError(e.toString()));
    }
  }

  Future<void> createOption(String optionText) async {
    try {
      final option = WheelOption(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        option: optionText,
        createdAt: DateTime.now(),
      );
      await addOption(option);
      await loadOptions();
    } catch (e) {
      emit(WheelError(e.toString()));
    }
  }

  void startSpinning() {
    final currentState = state;
    if (currentState is WheelLoaded && !currentState.isSpinning) {
      final selectedIndex = Random().nextInt(currentState.options.length);
      emit(currentState.copyWith(
        isSpinning: true,
        selectedIndex: selectedIndex,
      ));
    }
  }

  void stopSpinning() {
    final currentState = state;
    if (currentState is WheelLoaded && currentState.isSpinning) {
      emit(currentState.copyWith(isSpinning: false));
    }
  }

  void resetForNextSpin() {
    final currentState = state;
    if (currentState is WheelLoaded && !currentState.isSpinning) {
      // Reset the spinning state to allow another spin
      emit(currentState.copyWith(
        isSpinning: false,
        selectedIndex: null,
      ));
    }
  }

  Future<void> removeAllOptions() async {
    try {
      await clearOptions();
      await loadOptions();
    } catch (e) {
      emit(WheelError(e.toString()));
    }
  }
}