import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:spbos/common/constants.dart';
import 'package:spbos/common/theme.dart';
import 'package:spbos/l10n/l10n.dart';
import 'package:spbos/screens/handler/screen_handler.dart';
import 'package:spbos/screens/handler/viewmodel_handler.dart';

class App extends StatelessWidget {
  const App({this.production = false, super.key});

  final bool production;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<HandlerViewModel>(
          create: (context) => HandlerViewModel(),
        ),
        ChangeNotifierProvider<ThemeViewModel>(
          create: (context) => ThemeViewModel(),
        ),
      ],
      child: Consumer<ThemeViewModel>(
        builder: (context, theme, child) {
          if (theme.randomNumbers != null) {
            print('EL PRIMER VALOR: ${theme.randomNumbers![0]}');
          }
          return MaterialApp(
            debugShowCheckedModeBanner: !production,
            theme: theme.getTheme(),
            locale: Constants.spanish,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: const Material(child: HandlerScreen()),
          );
        },
      ),
    );
  }
}
