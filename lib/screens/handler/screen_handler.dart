import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:spbos/screens/businesses/screen_businesses.dart';
import 'package:spbos/screens/businesses/viewmodel_businesses.dart';
import 'package:spbos/screens/handler/viewmodel_handler.dart';
import 'package:spbos/screens/home/screen_home.dart';
import 'package:spbos/screens/home/viewmodel_home.dart';
import 'package:spbos/screens/login/screen_login.dart';
import 'package:spbos/screens/login/viewmodel_login.dart';

class HandlerScreen extends StatefulWidget {
  const HandlerScreen({super.key});

  @override
  State<HandlerScreen> createState() => _HandlerScreenState();
}

class _HandlerScreenState extends State<HandlerScreen> {
  bool loaded = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!loaded) {
      loaded = true;
      unawaited(_initApp());
    }
  }

  Future<void> _initApp() async {
    final provider = Provider.of<HandlerViewModel>(context);
    await provider.initShared();
    final userState = provider.userState();
    await _redirect(userState);
  }

  Future<void> _redirect(UserState userState) async {
    late Widget screen;
    switch (userState) {
      case UserState.logOut:
        {
          screen = ChangeNotifierProvider<LoginViewModel>(
            create: (context) => LoginViewModel(),
            builder: (context, child) => const LoginScreen(),
          );
        }
      case UserState.incomplete:
        {
          screen = ChangeNotifierProvider<BusinessesViewModel>(
            create: (context) => BusinessesViewModel(),
            builder: (context, child) => const BusinessesScreen(),
          );
        }
      case UserState.complete:
        {
          screen = ChangeNotifierProvider<HomeViewModel>(
            create: (context) => HomeViewModel(),
            builder: (context, child) => HomeScreen(),
          );
        }
    }

    await Navigator.of(
      context,
    ).pushReplacement(
      PageRouteBuilder<void>(
        pageBuilder: (context, animation, secondaryAnimation) {
          return screen;
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return const Material(
      child: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}
