import 'package:awesome_extensions/awesome_extensions.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:spbos/common/constants.dart';
import 'package:spbos/common/input_format.dart';
import 'package:spbos/common/utils.dart';
import 'package:spbos/common/widgets/common_space.dart';
import 'package:spbos/models/item/model_item.dart';
import 'package:spbos/screens/common/screen_add_item.dart';
import 'package:spbos/screens/home/sub_menu/selling_point/viewmodel_selling_point.dart';

class SellingPointScreen extends StatelessWidget {
  SellingPointScreen({super.key});

  final TextEditingController _amountController = TextEditingController();

  static Widget route() {
    return ChangeNotifierProvider(
      create: (context) => SellingPointViewModel(),
      builder: (context, _) => SellingPointScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Punto de Venta')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: Constants.maxWidth),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
            ),
            child: Consumer<SellingPointViewModel>(
              builder: (context, value, widget) {
                _calculateTotal(value.items);
                return Column(
                  children: [
                    const VSpace(space: 20),
                    IgnorePointer(
                      child: TotalTextInput(
                        amountController: _amountController,
                      ),
                    ),
                    const VSpace(space: 20),
                    Expanded(
                      child: ListView.builder(
                        padding: const EdgeInsets.only(bottom: 20),
                        itemCount: value.items
                            .where((item) => item.alias != null)
                            .length,
                        itemBuilder: (context, index) {
                          final item = value.items[index];
                          print('ITEM: $item');
                          return Dismissible(
                            key: Key('${item.id}'),
                            onDismissed: (_) => value.removeItem(index),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 8,
                              ),
                              child: Card(
                                child: ListTile(
                                  title: Text(
                                    item.description ?? '',
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await context.push<Item?>(const AddItemScreen());
          if (result != null && context.mounted) {
            Provider.of<SellingPointViewModel>(
              context,
              listen: false,
            ).addItem(result);
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  void _calculateTotal(List<Item> list) {
    final totalList = list
        .map((item) => item.total)
        .toList();
    _amountController.value = formatCurrencyList(totalList);
    // final formatted = currencyFormatList(totalList);
    // final text = '\$$formatted';
    // _amountController.value = TextEditingValue(
    //   text: text,
    //   selection: TextSelection.collapsed(offset: text.length),
    // );
  }
}

class TotalTextInput extends StatelessWidget {
  const TotalTextInput({
    required this.amountController,
    super.key,
  });

  final TextEditingController amountController;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: amountController,
      keyboardType: TextInputType.number,
      textAlign: TextAlign.right,
      readOnly: true,
      inputFormatters: [
        CurrencyInputFormatter(),
      ],
      decoration: const InputDecoration(
        labelText: 'Total',
        border: OutlineInputBorder(),
      ),
      style: const TextStyle(fontSize: 20),
    );
  }
}
