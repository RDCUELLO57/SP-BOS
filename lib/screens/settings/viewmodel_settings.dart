import 'package:flutter/foundation.dart';
import 'package:spbos/common/theme.dart';

class SettingsViewModel extends ChangeNotifier {
  AppMode _mode = AppMode.undefined;

  AppMode get mode => _mode;
  void setMode(AppMode mode) {
    _mode = mode;
    notifyListeners();
  }
}
