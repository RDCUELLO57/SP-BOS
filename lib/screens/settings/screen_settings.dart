import 'dart:async';

import 'package:awesome_extensions/awesome_extensions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:spbos/common/constants.dart';
import 'package:spbos/common/theme.dart';
import 'package:spbos/common/widgets/common_space.dart';
import 'package:spbos/screens/settings/viewmodel_settings.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();

  static Route<dynamic> route() {
    return MaterialPageRoute(
      builder: (_) => ChangeNotifierProvider(
        create: (context) => SettingsViewModel(),
        child: const SettingsScreen(),
      ),
    );
  }
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool loaded = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!loaded) {
      loaded = true;
      unawaited(_initScreen());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Configuraciones',
          style: context.headlineSmall,
        ),
      ),
      body: Consumer2<ThemeViewModel, SettingsViewModel>(
        builder: (context, theme, settings, child) {
          if (settings.mode == AppMode.undefined) {
            return const Center(child: CircularProgressIndicator());
          }
          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: Constants.maxWidth),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const VSpace(space: 40),
                    Text(
                      'Select Theme',
                      style: context.bodyLarge,
                    ),
                    const VSpace(space: 20),
                    CupertinoSlidingSegmentedControl<AppMode>(
                      groupValue: settings.mode,
                      children: <AppMode, Widget>{
                        AppMode.system: Text(
                          'System',
                          style: context.bodyMedium,
                        ),
                        AppMode.light: Text(
                          'Light',
                          style: context.bodyMedium,
                        ),
                        AppMode.dark: Text(
                          'Dark',
                          style: context.bodyMedium,
                        ),
                      },
                      onValueChanged: (mode) => _changeMode(
                        context,
                        theme,
                        settings,
                        mode!,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> _initScreen() async {
    final theme = Provider.of<ThemeViewModel>(context);
    final settings = Provider.of<SettingsViewModel>(context);
    final mode = await theme.getMode();
    settings.setMode(mode);
  }

  Future<void> _changeMode(
    BuildContext context,
    ThemeViewModel theme,
    SettingsViewModel settings,
    AppMode mode,
  ) async {
    await theme.setMode(mode);
    settings.setMode(mode);
  }
}
