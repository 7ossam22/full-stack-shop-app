import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

class Dimens {
  Dimens._();

  static const double smallPadding = 6.0;
  static const double defaultPadding = 8.0;
  static const double verticalPadding = 12.0;
  static const double horizontalPadding = 20.0;

  static const double smallBorderRadius = 10.0;
  static const double defaultBorderRadius = 16.0;
  static const double cardBorderRadius = 22.0;
  static const double heroBorderRadius = 28.0;

  /// The widest the page's content gets before it centres itself.
  static const double maxContentWidth = 1200.0;

  static const SizedBox tinyVerticalSpace = SizedBox(height: 8);
  static const SizedBox tinyHorizontalSpace = SizedBox(width: 8);
  static const SizedBox kSmallVerticalSpace = SizedBox(height: 10);
  static const SizedBox kMediumVerticalSpace = SizedBox(height: 16);
  static const SizedBox kLargeVerticalSpace = SizedBox(height: 24);

  /// Side padding that keeps the content centred on wide screens.
  static double pageHorizontalPadding(BuildContext context) {
    final double width = MediaQuery.sizeOf(context).width;
    return math.max(horizontalPadding, (width - maxContentWidth) / 2);
  }
}
