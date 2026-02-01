import 'package:flutter/material.dart';
import '../constants/app_constants.dart';

enum DeviceType { mobile, tablet, desktop }

class Responsive {
  final BuildContext context;

  Responsive(this.context);

  double get width => MediaQuery.of(context).size.width;
  double get height => MediaQuery.of(context).size.height;

  DeviceType get deviceType {
    if (width < AppConstants.mobileBreakpoint) {
      return DeviceType.mobile;
    } else if (width < AppConstants.tabletBreakpoint) {
      return DeviceType.tablet;
    } else {
      return DeviceType.desktop;
    }
  }

  bool get isMobile => deviceType == DeviceType.mobile;
  bool get isTablet => deviceType == DeviceType.tablet;
  bool get isDesktop => deviceType == DeviceType.desktop;

  double sp(double size) {
    // Responsive font size
    final baseWidth = AppConstants.mobileBreakpoint;
    return size * (width / baseWidth).clamp(0.8, 1.5);
  }

  double wp(double percentage) {
    // Width percentage
    return width * (percentage / 100);
  }

  double hp(double percentage) {
    // Height percentage
    return height * (percentage / 100);
  }

  EdgeInsets get pagePadding {
    if (isMobile) {
      return const EdgeInsets.all(16.0);
    } else if (isTablet) {
      return const EdgeInsets.all(24.0);
    } else {
      return const EdgeInsets.all(32.0);
    }
  }

  double get cardElevation => isMobile ? 2.0 : 4.0;

  double get iconSize {
    if (isMobile) return 24.0;
    if (isTablet) return 28.0;
    return 32.0;
  }
}

class ResponsiveBuilder extends StatelessWidget {
  final Widget Function(BuildContext context, DeviceType deviceType) builder;

  const ResponsiveBuilder({super.key, required this.builder});

  @override
  Widget build(BuildContext context) {
    final deviceType = Responsive(context).deviceType;
    return builder(context, deviceType);
  }
}