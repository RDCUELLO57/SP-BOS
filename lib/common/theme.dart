import 'dart:async';
import 'dart:ui';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeViewModel extends ChangeNotifier {
  ThemeViewModel() {
    unawaited(init());
  }

  static const String _themeMode = 'themeMode';
  ThemeData? _themeData;

  List<dynamic>? randomNumbers;

  final dio = Dio();

  Future<void> obtenerNegocios() async {
    const connection = true;
    if (connection) {
      final response = await dio.get<List<dynamic>>(
        "http://www.randomnumberapi"
        ".com/api/v1"
        ".0/random?min=100&max=1000&count=10",
      );
      print('${response.data}');
      if (response.statusCode == 200) {
        randomNumbers = response.data;
      } else {
        // el servidor esta caido o dio error
      }
    } else {
      // Logica local en caso de que no tenga internet
    }
  }

  final _darkMode = ThemeData(
    brightness: .dark,
    useMaterial3: true,
  );

  final _lightMode = ThemeData(
    brightness: .light,
    useMaterial3: true,
  );

  Future<void> init() async {
    final shared = await SharedPreferences.getInstance();
    final value = shared.getInt(_themeMode);
    _themeData = _getTheme(value ?? AppMode.dark.index);
    debugPrint('${_themeData?.brightness}');
    await obtenerNegocios();
    notifyListeners();
  }

  ThemeData getTheme() {
    final brightness = PlatformDispatcher.instance.platformBrightness;
    final isLight = brightness == .light;
    if (_themeData == null) {
      unawaited(setMode(.system));
    }
    return _themeData ?? (isLight ? _lightMode : _darkMode);
  }

  ThemeData _getTheme(int mode) {
    final brightness = PlatformDispatcher.instance.platformBrightness;
    final isLight = brightness == .light;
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
      case .system:
        await setSystemMode();
      case .light:
        await setLightMode();
      case .dark:
        await setDarkMode();
      case .undefined:
        {
          /* no-op*/
        }
    }
  }

  AppMode _intToMode(int mode) {
    switch (mode) {
      case 0:
        return .undefined;
      case 1:
        return .system;
      case 2:
        return .light;
      case 3:
        return .dark;
      default:
        return .system;
    }
  }
}

enum AppMode {
  undefined,
  system,
  light,
  dark,
}
