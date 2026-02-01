import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_fortune_wheel/flutter_fortune_wheel.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/utils/platform_utils.dart';
import '../cubit/wheel_cubit.dart';
import '../cubit/wheel_state.dart';

class WheelPage extends StatefulWidget {
  const WheelPage({super.key});

  @override
  State<WheelPage> createState() => _WheelPageState();
}

class _WheelPageState extends State<WheelPage> {
  final TextEditingController _controller = TextEditingController();
  final StreamController<int> _selectedController =
      StreamController<int>.broadcast();
  int _spinCount = 0;
  String? _lastResult;
  Timer? _safetyTimer;

  @override
  void initState() {
    super.initState();
    context.read<WheelCubit>().loadOptions();
  }

  @override
  void dispose() {
    _safetyTimer?.cancel();
    _controller.dispose();
    _selectedController.close();
    super.dispose();
  }

  void _handleSpinComplete(WheelLoaded state) {
    _safetyTimer?.cancel();
    if (state.isSpinning && state.selectedIndex != null) {
      context.read<WheelCubit>().stopSpinning();
      final selectedOption = state.options[state.selectedIndex!];

      setState(() {
        _spinCount++;
        _lastResult = selectedOption.option;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.stars, color: Colors.white),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Result #$_spinCount",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                    Text(
                      selectedOption.option,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          backgroundColor: Colors.pink[400],
          duration: const Duration(seconds: 3),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      );

      PlatformUtils.heavyHaptic();

      // Reset for next spin after a short delay
      Future.delayed(const Duration(milliseconds: 500), () {
        if (mounted) {
          context.read<WheelCubit>().resetForNextSpin();
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final responsive = Responsive(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Wheel of Decisions"), elevation: 0),
      body: BlocConsumer<WheelCubit, WheelState>(
        listener: (context, state) {
          if (state is WheelError) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
          if (state is WheelLoaded && state.selectedIndex != null) {
            _selectedController.add(state.selectedIndex!);

            if (state.isSpinning) {
              _safetyTimer?.cancel();
              // Safety timer: if animation doesn't complete in 3.5s (animation is 3s), force complete
              _safetyTimer = Timer(const Duration(milliseconds: 3500), () {
                if (mounted && state.isSpinning) {
                  _handleSpinComplete(state);
                }
              });
            }
          }
        },
        builder: (context, state) {
          if (state is WheelLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is WheelLoaded) {
            return Column(
              children: [
                // Last result display
                if (_lastResult != null)
                  Container(
                    margin: const EdgeInsets.all(16),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.pink[100]!, Colors.pink[50]!],
                      ),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.pink[200]!),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.emoji_events, color: Colors.pink[600]),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Last Result',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.pink[600],
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Text(
                                _lastResult!,
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.pink[800],
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.close, size: 18),
                          onPressed: () {
                            setState(() {
                              _lastResult = null;
                            });
                          },
                          color: Colors.pink[400],
                        ),
                      ],
                    ),
                  ),

                Expanded(
                  child: state.options.length < 2
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.casino,
                                size: responsive.wp(20),
                                color: Colors.pink[200],
                              ),
                              SizedBox(height: responsive.hp(2)),
                              Text(
                                'Add at least 2 options',
                                style: Theme.of(
                                  context,
                                ).textTheme.headlineSmall,
                              ),
                              SizedBox(height: responsive.hp(1)),
                              Text(
                                'to start spinning!',
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                            ],
                          ),
                        )
                      : Padding(
                          padding: responsive.pagePadding,
                          child: FortuneWheel(
                            key: ValueKey(state.options.length),
                            selected: _selectedController.stream,
                            animateFirst: false,
                            physics: CircularPanPhysics(
                              duration: const Duration(seconds: 3),
                              curve: Curves.decelerate,
                            ),
                            onAnimationEnd: () => _handleSpinComplete(state),
                            items: state.options
                                .map(
                                  (option) => FortuneItem(
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Text(
                                        option.option,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    style: FortuneItemStyle(
                                      color: Colors.pink[100]!,
                                      borderColor: Colors.pink[300]!,
                                      borderWidth: 2,
                                    ),
                                  ),
                                )
                                .toList(),
                          ),
                        ),
                ),

                Padding(
                  padding: responsive.pagePadding,
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _controller,
                          decoration: const InputDecoration(
                            hintText: "Add option...",
                          ),
                          onSubmitted: (value) {
                            if (value.isNotEmpty) {
                              context.read<WheelCubit>().createOption(value);
                              _controller.clear();
                              PlatformUtils.lightHaptic();
                            }
                          },
                        ),
                      ),
                      const SizedBox(width: 8),
                      IconButton(
                        icon: const Icon(Icons.add),
                        onPressed: () {
                          if (_controller.text.isNotEmpty) {
                            context.read<WheelCubit>().createOption(
                              _controller.text,
                            );
                            _controller.clear();
                            PlatformUtils.lightHaptic();
                          }
                        },
                      ),
                    ],
                  ),
                ),

                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: responsive.pagePadding.horizontal,
                    vertical: 8,
                  ),
                  child: Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    alignment: WrapAlignment.center,
                    children: [
                      ElevatedButton.icon(
                        onPressed: state.options.length < 2 || state.isSpinning
                            ? null
                            : () {
                                context.read<WheelCubit>().startSpinning();
                                PlatformUtils.mediumHaptic();
                              },
                        icon: Icon(
                          state.isSpinning
                              ? Icons.hourglass_top
                              : Icons.play_arrow,
                        ),
                        label: Text(
                          state.isSpinning
                              ? "Spinning..."
                              : (_spinCount == 0 ? "Spin" : "Spin Again!"),
                        ),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 12,
                          ),
                        ),
                      ),
                      if (_spinCount > 0)
                        ElevatedButton.icon(
                          onPressed: () {
                            setState(() {
                              _spinCount = 0;
                              _lastResult = null;
                            });
                          },
                          icon: const Icon(Icons.refresh),
                          label: const Text("Reset Count"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange[300],
                            foregroundColor: Colors.white,
                          ),
                        ),
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red[300],
                          foregroundColor: Colors.white,
                        ),
                        onPressed: state.options.isEmpty
                            ? null
                            : () {
                                showDialog(
                                  context: context,
                                  builder: (dialogContext) => AlertDialog(
                                    title: const Text("Clear All Options?"),
                                    content: const Text(
                                      "This will remove all options and reset the spin count.",
                                    ),
                                    actions: [
                                      TextButton(
                                        onPressed: () =>
                                            Navigator.pop(dialogContext),
                                        child: const Text("Cancel"),
                                      ),
                                      TextButton(
                                        onPressed: () {
                                          context
                                              .read<WheelCubit>()
                                              .removeAllOptions();
                                          setState(() {
                                            _spinCount = 0;
                                            _lastResult = null;
                                          });
                                          Navigator.pop(dialogContext);
                                          PlatformUtils.heavyHaptic();
                                        },
                                        child: const Text("Delete"),
                                      ),
                                    ],
                                  ),
                                );
                              },
                        icon: const Icon(Icons.clear_all),
                        label: const Text("Clear All"),
                      ),
                    ],
                  ),
                ),

                if (state.options.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      "${state.options.length} options • ${_spinCount} spins",
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                SizedBox(height: responsive.hp(2)),
              ],
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}
