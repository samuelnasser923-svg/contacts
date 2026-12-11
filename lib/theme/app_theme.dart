import 'package:flutter/material.dart';

/// Colours read off the Figma frames (Contact App, 402 x 874 frames).
class AppColors {
  static const bg = Color(0xFF29384D); // screen background
  static const cream = Color(0xFFFFF1D4); // text, buttons, card info panel
  static const card = Color(0xFF27303D); // scrim behind the bottom sheet
  static const red = Color(0xFFF93E3E); // delete
  static const dim = Color(0xFFA89F8E); // background content behind the sheet
}

/// The design is drawn on a 402 x 874 frame; every measurement below is in
/// design pixels and is scaled from the real screen width.
const double kDesignWidth = 402;
const double kDesignHeight = 874;

double uiScale(BuildContext context) =>
    MediaQuery.sizeOf(context).width / kDesignWidth;

extension DesignScale on BuildContext {
  double get k => uiScale(this);

  /// Design pixels -> screen pixels.
  double px(double designPixels) => designPixels * k;
}

ThemeData buildTheme() {
  final scheme = ColorScheme.fromSeed(
    seedColor: AppColors.cream,
    brightness: Brightness.dark,
  ).copyWith(
    primary: AppColors.cream,
    secondary: AppColors.cream,
    surface: AppColors.bg,
    onPrimary: AppColors.bg,
  );

  return ThemeData(
    useMaterial3: false,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.bg,
    fontFamily: 'Roboto',
    colorScheme: scheme,
    textSelectionTheme: const TextSelectionThemeData(
      cursorColor: AppColors.cream,
      selectionColor: Color(0x55FFF1D4),
      selectionHandleColor: AppColors.cream,
    ),
  );
}
