import 'package:awesome_extensions/awesome_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:spbos/common/constants.dart';
import 'package:spbos/common/utils.dart';
import 'package:spbos/common/widgets/common_action_item.dart';
import 'package:spbos/common/widgets/common_space.dart';
import 'package:spbos/models/article/model_article.dart';
import 'package:spbos/models/item/model_item.dart';
import 'package:spbos/screens/common/screen_add_article.dart';
import 'package:spbos/screens/common/screen_camera.dart';

class AddItemScreen extends StatefulWidget {
  const AddItemScreen({super.key});

  @override
  State<AddItemScreen> createState() => _AddItemScreenState();
}

class _AddItemScreenState extends State<AddItemScreen> {
  final _productController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _priceController = TextEditingController();
  final _quantityController = TextEditingController();
  final _totalController = TextEditingController();
  final _article = ValueNotifier<Article?>(null);
  final _total = ValueNotifier<double>(0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Alta de Item')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: Constants.maxWidth),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          const VSpace(space: 20),
                          Row(
                            children: [
                              Expanded(
                                child: TextFormField(
                                  controller: _productController,
                                  keyboardType: TextInputType.text,
                                  decoration: const InputDecoration(
                                    labelText: 'Producto',
                                    border: OutlineInputBorder(),
                                  ),
                                  style: const TextStyle(fontSize: 20),
                                ),
                              ),
                              ItemActionButton(
                                space: 10,
                                icon: Icons.qr_code,
                                onChange: () async {
                                  final result = await context.push<String>(
                                    const CameraScreen(),
                                  );
                                  print('RESULT: $result');
                                },
                              ),
                              ItemActionButton(
                                space: 10,
                                icon: Icons.add,
                                onChange: () async {
                                  final result = await context.push<Article?>(
                                    const AddArticleScreen(
                                      title: 'Alta de Artículo',
                                    ),
                                  );
                                  _updateResult(result);
                                },
                              ),
                            ],
                          ),
                          const VSpace(space: 40),
                          TextFormField(
                            controller: _descriptionController,
                            keyboardType: TextInputType.text,
                            maxLines: null,
                            decoration: const InputDecoration(
                              labelText: 'Descripción del Artículo',
                              border: OutlineInputBorder(),
                            ),
                            style: const TextStyle(fontSize: 20),
                          ),
                          const VSpace(space: 40),
                          TextFormField(
                            controller: _quantityController,
                            keyboardType: TextInputType.number,
                            textAlign: TextAlign.right,
                            decoration: const InputDecoration(
                              labelText: 'Cantidad',
                              border: OutlineInputBorder(),
                            ),
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                            ],
                            style: const TextStyle(fontSize: 20),
                            onChanged: (_) => _calculateTotal(),
                          ),
                          const VSpace(space: 20),
                          TextFormField(
                            controller: _priceController,
                            keyboardType: TextInputType.number,
                            textAlign: TextAlign.right,
                            decoration: const InputDecoration(
                              labelText: 'Precio Venta',
                              prefix: Text(r'$'),
                              border: OutlineInputBorder(),
                            ),
                            style: const TextStyle(fontSize: 20),
                            onChanged: (_) => _calculateTotal(),
                          ),
                          const VSpace(space: 20),
                          IgnorePointer(
                            child: TextFormField(
                              controller: _totalController,
                              keyboardType: TextInputType.number,
                              textAlign: TextAlign.right,
                              readOnly: true,
                              decoration: const InputDecoration(
                                labelText: 'Importe',
                                border: OutlineInputBorder(),
                              ),
                              style: const TextStyle(fontSize: 20),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const VSpace(space: 30),
                  ElevatedButton(
                    child: const Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: 20,
                      ),
                      child: Text('Agregar'),
                    ),
                    onPressed: () {
                      final price =
                          _article.value?.price ??
                          double.tryParse(_priceController.text) ??
                          0;
                      context.pop(
                        Item(
                          id: 1,
                          barcode: _article.value?.barcode ?? '',
                          description:
                              _article.value?.description ??
                              _descriptionController.text,
                          alias: _article.value?.alias ?? '',
                          price: price,
                          quantity: int.tryParse(_quantityController.text) ?? 0,
                          total: _total.value,
                        ),
                      );
                    },
                  ),
                  const VSpace(space: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _calculateTotal() {
    final multiply = int.tryParse(_quantityController.text) ?? 0;
    final price = double.parse(
      _priceController.text.replaceAll(',', '.'),
    );
    _total.value = price * multiply;
    _totalController.value = formatCurrency('${_total.value}');
  }

  void _updateResult(Article? result) {
    if (result != null) {
      final price = result.price ?? 0;
      final regex = RegExp(r'([.]*0)(?!.*\d)');
      final format = price.toString().replaceAll(
        regex,
        '',
      );
      _productController.text = result.alias ?? '';
      _descriptionController.text = result.description ?? '';
      _priceController.text = format;
      _quantityController.text = '1';
      _calculateTotal();

      _article.value = result;
    }
  }
}
