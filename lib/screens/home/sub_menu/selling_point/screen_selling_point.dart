import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:spbos/common/input_format.dart';

class SellingPointScreen extends StatelessWidget {
  const SellingPointScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Punto de Venta')),
      body: Column(
        children: [
          TotalTextInput(amountController: amountController)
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
