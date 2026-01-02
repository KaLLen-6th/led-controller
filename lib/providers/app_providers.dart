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
  double lampAnimationTarget = lampOffFrame;

  // ================= FIREBASE LISTENER =================
  void initFirebaseListener() {
    // LISTEN STATUS LED
    database.child('DataLed').onValue.listen((event) {
      final value = event.snapshot.value == true;
      isLampOn = value;
      _syncAnimation();
      _syncLampAnimation();
      notifyListeners();
    });

    // LISTEN MODE AUTO
    database.child('DataLed_AUTO').onValue.listen((event) {
      isAutoMode = event.snapshot.value == true;
      notifyListeners();
    });
  }

  // ================= MANUAL SWITCH =================
  Future<void> setLamp(bool value) async {
    if (isAutoMode) return; // LOCK saat auto aktif

    isLampOn = value;
    _syncAnimation();
    _syncLampAnimation();
    notifyListeners();

    await database.child('DataLed').set(value);
  }

  // ================= AUTO MODE =================
  Future<void> setAutoMode(bool value) async {
    isAutoMode = value;
    notifyListeners();

    await database.child('DataLed_AUTO').set(value);
  }

  // ================= HELPER =================
  void _syncAnimation() {
    // LED ON → DAY
    animationTarget = isLampOn ? dayFrame : nightFrame;
  }

  void _syncLampAnimation() {
    // BOHLAM DIAM DI FRAME
    lampAnimationTarget = isLampOn ? lampOnFrame : lampOffFrame;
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
