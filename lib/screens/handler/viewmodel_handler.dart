import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:spbos/common/constants.dart';
import 'package:spbos/models/app_user/model_app_user.dart';
import 'package:spbos/models/business/model_business.dart';

class HandlerViewModel extends ChangeNotifier {
   SharedPreferences? _prefs;

  Future<void> initShared() async {
    _prefs = await SharedPreferences.getInstance();
  }

  Future<void> saveUser(String email, String password) async {
    final user = AppUser(email: email, password: password);
    await _prefs?.setString(Constants.spCredentials, jsonEncode(user.toJson()));
  }

  Future<void> saveBusiness(Business business) async {
    final credentials = _prefs?.getString(Constants.spCredentials);
    if (credentials != null) {
      final user = AppUser.fromJson(
        jsonDecode(credentials) as Map<String, dynamic>,
      );
      final updatedUser = user.copyWith(
        businessId: business.id,
        businessName: business.name,
      );
      await _prefs?.setString(
        Constants.spCredentials,
        jsonEncode(updatedUser.toJson()),
      );
    }
  }

  Future<bool> clearBusiness() async {
    final credentials = _prefs?.getString(Constants.spCredentials);
    if (credentials != null) {
      final user = AppUser.fromJson(
        jsonDecode(credentials) as Map<String, dynamic>,
      );
      final updatedUser = user.copyWith(
        businessId: null,
        businessName: null,
      );
      final result = await _prefs?.setString(
        Constants.spCredentials,
        jsonEncode(updatedUser.toJson()),
      );
      return result ?? false;
    }
    return false;
  }

  Future<bool> saveData(String? name, String? lastName) async {
    final credentials = _prefs?.getString(Constants.spCredentials);
    if (credentials != null) {
      final user = AppUser.fromJson(
        jsonDecode(credentials) as Map<String, dynamic>,
      );
      final updatedUser = user.copyWith(name: name, lastName: lastName);
      final saved = await _prefs?.setString(
        Constants.spCredentials,
        jsonEncode(updatedUser.toJson()),
      );
      return saved ?? false;
    }
    return false;
  }

  UserState userState() {
    final credentials = _prefs?.getString(Constants.spCredentials);
    if (credentials != null) {
      final user = AppUser.fromJson(
        jsonDecode(credentials) as Map<String, dynamic>,
      );
      return user.businessId != null
          ? UserState.complete
          : UserState.incomplete;
    }
    return UserState.logOut;
  }

  AppUser? getUser() {
    final credentials = _prefs?.getString(Constants.spCredentials);
    if (credentials != null) {
      final user = AppUser.fromJson(
        jsonDecode(credentials) as Map<String, dynamic>,
      );
      return user;
    }
    return null;
  }

  Future<bool> logout() async {
    final removed = await _prefs?.remove(Constants.spCredentials);
    return removed ?? false;
  }
}

enum UserState { logOut, incomplete, complete }
