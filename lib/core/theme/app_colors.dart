import 'package:flutter/painting.dart';

/// Rushd Studio palette, taken from the app designs:
/// sand background, deep petrol, calm sea green.
abstract final class AppColors {
  // Brand
  static const petrol = Color(0xFF00384D);
  static const petrolDeep = Color(0xFF062F3A);
  static const petrolNight = Color(0xFF041E28);
  static const teal = Color(0xFF0C4B55);
  static const seaGreen = Color(0xFF2E9E8F);
  static const green = Color(0xFF0F766E);
  static const mint = Color(0xFF7ED9C3);
  static const mintSoft = Color(0xFFCDEFE3);

  // Surfaces
  static const sand = Color(0xFFF4F0E8);
  static const paper = Color(0xFFFFFDF9);
  static const sandDeep = Color(0xFFECE5D8);
  static const divider = Color(0xFFEEE8DB);
  static const border = Color(0xFFE7DFD0);

  // Text
  static const ink = Color(0xFF0A2530);
  static const inkSoft = Color(0xFF3F5359);
  static const inkMuted = Color(0xFF53676D);

  // Tints for tool cards and selected states
  static const tintMint = Color(0xFFE4F2EC);
  static const tintSky = Color(0xFFDCEBEE);
  static const tintGreen = Color(0xFFD7EFE6);
  static const tintStone = Color(0xFFE9E5DA);

  // Feedback (not in the designs yet)
  static const error = Color(0xFFB42318);
}
