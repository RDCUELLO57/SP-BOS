import 'dart:async';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeViewModel extends ChangeNotifier {
  ThemeViewModel() {
    unawaited(init());
  }

  static const String _themeMode = 'themeMode';
  ThemeData? _themeData;

  final _darkMode = ThemeData(
    brightness: Brightness.dark,
    useMaterial3: true,
  );

  final _lightMode = ThemeData(
    brightness: Brightness.light,
    useMaterial3: true,
  );

  Future<void> init() async {
    final shared = await SharedPreferences.getInstance();
    final value = shared.getInt(_themeMode);
    _themeData = _getTheme(value ?? AppMode.dark.index);
    debugPrint('${_themeData?.brightness}');
    notifyListeners();
  }

  ThemeData getTheme() {
    final brightness = PlatformDispatcher.instance.platformBrightness;
    final isLight = brightness == Brightness.light;
    if (_themeData == null) {
      unawaited(setMode(AppMode.system));
    }
    return _themeData ?? (isLight ? _lightMode : _darkMode);
  }

  ThemeData _getTheme(int mode) {
    final brightness = PlatformDispatcher.instance.platformBrightness;
    final isLight = brightness == Brightness.light;
    switch (mode) {
      case 0:
        return isLight ? _lightMode : _darkMode;
      case 1:
        return isLight ? _lightMode : _darkMode;
      case 2:
        return _lightMode;
      case 3:
        return _darkMode;
      default:
        return isLight ? _lightMode : _darkMode;
    }
  }

  Future<void> setSystemMode() async {
    _themeData = _getTheme(AppMode.system.index);
    final shared = await SharedPreferences.getInstance();
    await shared.setInt(_themeMode, AppMode.system.index);
    notifyListeners();
  }

  Future<void> setDarkMode() async {
    _themeData = _darkMode;
    final shared = await SharedPreferences.getInstance();
    await shared.setInt(_themeMode, AppMode.dark.index);
    notifyListeners();
  }

  Future<void> setLightMode() async {
    _themeData = _lightMode;
    final shared = await SharedPreferences.getInstance();
    await shared.setInt(_themeMode, AppMode.light.index);
    notifyListeners();
  }

  Future<AppMode> getMode() async {
    final shared = await SharedPreferences.getInstance();
    final value = shared.getInt(_themeMode);
    return _intToMode(value ?? AppMode.light.index);
  }

  Future<void> setMode(AppMode mode) async {
    switch (mode) {
      case AppMode.system:
        await setSystemMode();
      case AppMode.light:
        await setLightMode();
      case AppMode.dark:
        await setDarkMode();
      case AppMode.undefined: { /* no-op*/ }
    }
  }

  AppMode _intToMode(int mode) {
    switch (mode) {
      case 0:
        return AppMode.undefined;
      case 1:
        return AppMode.system;
      case 2:
        return AppMode.light;
      case 3:
        return AppMode.dark;
      default:
        return AppMode.system;
    }
  }
}

enum AppMode {
  undefined,
  system,
  light,
  dark,
}
