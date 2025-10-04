import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:spbos/common/input_format.dart';
import 'package:spbos/common/widgets/common_space.dart';

class SellingPointScreen extends StatelessWidget {
  SellingPointScreen({super.key});

  final TextEditingController _amountController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Punto de Venta')),
      body: Column(
        children: [
          const VSpace(space: 40),
          TotalTextInput(amountController: _amountController)
        ],
      ),
    );
  }
}

class TotalTextInput extends StatelessWidget {
  const TotalTextInput({required this.amountController, super.key});

  final TextEditingController amountController;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: amountController,
      keyboardType: TextInputType.number,
      textAlign: TextAlign.right,
      inputFormatters: <TextInputFormatter>[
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
