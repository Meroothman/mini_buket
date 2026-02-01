import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class PlatformUtils {
  static bool get isIOS => !kIsWeb && Platform.isIOS;
  static bool get isAndroid => !kIsWeb && Platform.isAndroid;
  static bool get isWeb => kIsWeb;
  static bool get isMobile => isIOS || isAndroid;
  static bool get isDesktop => !kIsWeb && (Platform.isMacOS || Platform.isWindows || Platform.isLinux);

  // Get platform-specific scroll physics
  static ScrollPhysics get scrollPhysics {
    if (isIOS) {
      return const BouncingScrollPhysics();
    } else {
      return const ClampingScrollPhysics();
    }
  }

  // Get platform-specific page transition
  static PageTransitionsBuilder get pageTransition {
    if (isIOS) {
      return const CupertinoPageTransitionsBuilder();
    } else {
      return const FadeUpwardsPageTransitionsBuilder();
    }
  }

  // Platform-specific haptic feedback
  static void lightHaptic() {
    if (isMobile) {
      // Add haptic feedback package if needed
      // HapticFeedback.lightImpact();
    }
  }

  static void mediumHaptic() {
    if (isMobile) {
      // HapticFeedback.mediumImpact();
    }
  }

  static void heavyHaptic() {
    if (isMobile) {
      // HapticFeedback.heavyImpact();
    }
  }

  // Get safe area padding
  static EdgeInsets getSafeAreaPadding(BuildContext context) {
    return MediaQuery.of(context).padding;
  }

  // Check if device has notch
  static bool hasNotch(BuildContext context) {
    final padding = MediaQuery.of(context).padding;
    return padding.top > 20;
  }
}