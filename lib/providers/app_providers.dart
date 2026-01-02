import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:ledscreen/color/color_theme.dart';

class AppProvider extends ChangeNotifier {
  final database = FirebaseDatabase.instance.ref();

  // ================= STATE =================
  bool isLampOn = false;
  bool isAutoMode = false;

  // ================= LOTTIE CARD FRAME =================
  static const double nightFrame = 0.25;
  static const double dayFrame = 0.75;
  double animationTarget = nightFrame; // default NIGHT

  // ================= LOTTIE LAMP FRAME =================
  static const double lampOffFrame = 0.25;
  static const double lampOnFrame = 0.75;
  double lampAnimationTarget = lampOnFrame;

  // ================= MANUAL SWITCH =================
  void setLamp(bool value) {
    if (isAutoMode) return;

    isLampOn = value;
    _syncAnimation();
    _syncLampAnimation();

    notifyListeners();
    database.child('DataLed').set(value);
  }

  // ================= FROM FIREBASE (AUTO) =================
  void setLampFromFirebase(bool value) {
    isLampOn = value;
    _syncAnimation();
    _syncLampAnimation();
    notifyListeners();
  }

  // ================= HELPER =================
  void _syncAnimation() {
    // ON = NIGHT, OFF = DAY
    animationTarget = isLampOn ? dayFrame : nightFrame;
  }

  void _syncLampAnimation() {
    lampAnimationTarget = isLampOn ? lampOffFrame : lampOnFrame;
  }

  // ================= THEME =================
  double get _t =>
      ((animationTarget - nightFrame) / (dayFrame - nightFrame))
          .clamp(0.0, 1.0);

  Color get animatedBackground =>
      Color.lerp(ColorTheme.darkNavy, ColorTheme.white, _t)!;

  Color get animatedBackgroundReverse =>
      Color.lerp(ColorTheme.white, ColorTheme.black, _t)!;

  Color get animatedTextColor =>
      Color.lerp(Colors.white, Colors.black, _t)!;

  LinearGradient get animatedCardGradient => LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color.lerp(ColorTheme.skyblue, ColorTheme.lightyellow, _t)!
          .withValues(alpha: 0.9),
      Color.lerp(ColorTheme.night, ColorTheme.day, _t)!
          .withValues(alpha: 0.9),
    ],
  );
}
