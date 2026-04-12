import 'package:flutter/material.dart';

// ignore: avoid_classes_with_only_static_members
class DeviceUtils {
  static bool isMobile(BuildContext context) => MediaQuery.sizeOf(context).width < 600;
  static bool isTablet(BuildContext context) => MediaQuery.sizeOf(context).width >= 600;
}

extension DeviceTypeExtension on BuildContext {
  bool get isMobile => DeviceUtils.isMobile(this);
  bool get isTablet => DeviceUtils.isTablet(this);
}
