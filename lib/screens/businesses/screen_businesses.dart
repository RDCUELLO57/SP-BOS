import 'dart:async';

import 'package:awesome_extensions/awesome_extensions.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:spbos/common/constants.dart';
import 'package:spbos/l10n/gen/app_localizations.dart';
import 'package:spbos/models/business/model_business.dart';
import 'package:spbos/screens/businesses/viewmodel_businesses.dart';
import 'package:spbos/screens/handler/viewmodel_handler.dart';
import 'package:spbos/screens/home/screen_home.dart';
import 'package:spbos/screens/home/viewmodel_home.dart';

class BusinessesScreen extends StatefulWidget {
  const BusinessesScreen({super.key});

  @override
  State<BusinessesScreen> createState() => _BusinessesScreenState();
}

class _BusinessesScreenState extends State<BusinessesScreen> {

  String saludo = "Como Estas";
  @override
  void initState() {
    super.initState();

    // Logica API
    llamarALaAPI();
  }

  Future<void> llamarALaAPI() async {
    final logicaDeNegocio = Future.delayed(const Duration
      (seconds: 5), () {
      setState(() {
        saludo = "Chau, me voy";
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    print('SE ACABA DE LLAMAR CON: $saludo');
    final locale = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(locale.businessSelectionTitle)),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: Constants.maxWidth),
          child: Consumer<BusinessesViewModel>(
            builder: (context, model, child) {
              return Column(
                children: [
                  Text(saludo),
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.symmetric(
                        vertical: 20,
                        horizontal: 10,
                      ),
                      children: model.businesses
                          .asMap()
                          .map(
                            (index, business) => MapEntry(
                              index,
                              BusinessItem(
                                index: index,
                                business: business,
                                onTap: (business) async {
                                  await _saveBusiness(
                                    context,
                                    business,
                                  );
                                },
                              ),
                            ),
                          )
                          .values
                          .toList(),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Future<void> _saveBusiness(BuildContext context, Business business) async {
    final provider = context.read<HandlerViewModel>();
    await provider.saveBusiness(business);
    if (context.mounted) {
      await context.pushReplacement(
        ChangeNotifierProvider<HomeViewModel>(
          create: (context) => HomeViewModel(),
          builder: (context, child) => HomeScreen(),
        ),
      );
    }
  }
}

class BusinessItem extends StatelessWidget {
  const BusinessItem({
    required this.index,
    required this.business,
    required this.onTap,
    super.key,
  });

  final int index;
  final Business business;

  final void Function(Business) onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Card(
        elevation: 15,
        child: InkWell(
          onTap: () => onTap(business),
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              vertical: 12,
            ),
            child: ListTile(
              leading: const Icon(
                Icons.store_mall_directory_outlined,
              ),
              title: Text(
                '${index + 1} - ${business.name}',
              ),
            ),
          ),
        ),
      ),
    );
  }
}
