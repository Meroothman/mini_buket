import 'dart:math';
import 'package:flutter/material.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_theme.dart';

class AnimatedJar extends StatefulWidget {
  final int noteCount;
  final VoidCallback? onTap;
  final bool isAnimating;

  const AnimatedJar({
    super.key,
    required this.noteCount,
    this.onTap,
    this.isAnimating = false,
  });

  @override
  State<AnimatedJar> createState() => _AnimatedJarState();
}

class _AnimatedJarState extends State<AnimatedJar>
    with TickerProviderStateMixin {
  late AnimationController _shakeController;
  late AnimationController _fillController;
  late AnimationController _particleController;
  late Animation<double> _shakeAnimation;
  late Animation<double> _fillAnimation;

  final List<Particle> _particles = [];
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    
    // Shake animation when jar is tapped
    _shakeController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _shakeAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(
      parent: _shakeController,
      curve: Curves.elasticOut,
    ));

    // Fill level animation
    _fillController = AnimationController(
      duration: AppConstants.mediumAnimation,
      vsync: this,
    );
    _fillAnimation = Tween<double>(
      begin: 0,
      end: _getFillLevel(),
    ).animate(CurvedAnimation(
      parent: _fillController,
      curve: Curves.easeInOut,
    ));

    // Particle animation for adding notes
    _particleController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _fillController.forward();
  }

  @override
  void didUpdateWidget(AnimatedJar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.noteCount != widget.noteCount) {
      // Animate fill level change
      _fillAnimation = Tween<double>(
        begin: _fillAnimation.value,
        end: _getFillLevel(),
      ).animate(CurvedAnimation(
        parent: _fillController,
        curve: Curves.easeInOut,
      ));
      _fillController.forward(from: 0);

      // Show particles when adding
      if (widget.noteCount > oldWidget.noteCount) {
        _generateParticles();
        _particleController.forward(from: 0);
      }
    }

    if (widget.isAnimating && !oldWidget.isAnimating) {
      _shakeController.forward(from: 0);
    }
  }

  double _getFillLevel() {
    if (widget.noteCount == 0) return 0;
    return (widget.noteCount / AppConstants.maxVisibleNotes).clamp(0.0, 1.0);
  }

  void _generateParticles() {
    _particles.clear();
    for (int i = 0; i < 15; i++) {
      _particles.add(Particle(
        x: _random.nextDouble() * AppConstants.jarWidth,
        y: AppConstants.jarHeight * 0.3,
        vx: (_random.nextDouble() - 0.5) * 4,
        vy: -_random.nextDouble() * 8 - 2,
        color: Colors.pink[(_random.nextInt(4) + 1) * 100]!,
      ));
    }
  }

  @override
  void dispose() {
    _shakeController.dispose();
    _fillController.dispose();
    _particleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: AnimatedBuilder(
        animation: Listenable.merge([
          _shakeController,
          _fillController,
          _particleController,
        ]),
        builder: (context, child) {
          final shake = sin(_shakeAnimation.value * pi * 4) *
              AppConstants.jarMaxRotation *
              (1 - _shakeAnimation.value);

          return Transform.rotate(
            angle: shake,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Particles
                ..._particles.map((particle) {
                  final progress = _particleController.value;
                  final x = particle.x + particle.vx * progress * 100;
                  final y = particle.y + particle.vy * progress * 100 +
                      (progress * progress * 500); // Gravity
                  final opacity = (1 - progress).clamp(0.0, 1.0);

                  return Positioned(
                    left: x,
                    top: y,
                    child: Opacity(
                      opacity: opacity,
                      child: Icon(
                        Icons.favorite,
                        size: 12,
                        color: particle.color,
                      ),
                    ),
                  );
                }),

                // Jar container
                Container(
                  width: AppConstants.jarWidth,
                  height: AppConstants.jarHeight,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Colors.white.withOpacity(0.9),
                        Colors.pink[50]!.withOpacity(0.8),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: AppTheme.primaryPink,
                      width: 3,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppTheme.primaryPink.withOpacity(0.3),
                        blurRadius: 15,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(17),
                    child: Stack(
                      children: [
                        // Fill indicator
                        Positioned(
                          bottom: 0,
                          left: 0,
                          right: 0,
                          child: AnimatedContainer(
                            duration: AppConstants.mediumAnimation,
                            height: AppConstants.jarHeight * _fillAnimation.value,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  AppTheme.primaryPink.withOpacity(0.3),
                                  AppTheme.primaryPink.withOpacity(0.6),
                                ],
                              ),
                            ),
                          ),
                        ),

                        // Notes representation
                        if (widget.noteCount > 0)
                          Positioned.fill(
                            child: Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: LayoutBuilder(
                                builder: (context, constraints) {
                                  return Wrap(
                                    spacing: 8,
                                    runSpacing: 8,
                                    children: List.generate(
                                      min(widget.noteCount, 15),
                                      (index) => Transform.rotate(
                                        angle: (_random.nextDouble() - 0.5) * 0.3,
                                        child: Icon(
                                          Icons.note,
                                          size: 20,
                                          color: Colors.pink[
                                              (_random.nextInt(4) + 3) * 100],
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),

                        // Center content
                        Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              TweenAnimationBuilder<double>(
                                tween: Tween(begin: 0.8, end: 1.0),
                                duration: const Duration(milliseconds: 800),
                                curve: Curves.elasticOut,
                                builder: (context, scale, child) {
                                  return Transform.scale(
                                    scale: scale,
                                    child: Icon(
                                      Icons.favorite,
                                      size: 60,
                                      color: AppTheme.accentPink,
                                    ),
                                  );
                                },
                              ),
                              const SizedBox(height: 12),
                              Text(
                                "Gratitude Jar",
                                style: TextStyle(
                                  color: AppTheme.textPrimaryPink,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(20),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.1),
                                      blurRadius: 8,
                                    ),
                                  ],
                                ),
                                child: Text(
                                  "${widget.noteCount} notes",
                                  style: TextStyle(
                                    color: AppTheme.textPrimaryPink,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Jar lid
                Positioned(
                  top: -15,
                  child: Container(
                    width: AppConstants.jarWidth * 0.7,
                    height: 30,
                    decoration: BoxDecoration(
                      color: AppTheme.primaryPink,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(
                        color: AppTheme.primaryPinkDark,
                        width: 2,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class Particle {
  final double x;
  final double y;
  final double vx;
  final double vy;
  final Color color;

  Particle({
    required this.x,
    required this.y,
    required this.vx,
    required this.vy,
    required this.color,
  });
}