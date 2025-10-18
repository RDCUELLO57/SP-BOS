import 'package:awesome_extensions/awesome_extensions.dart';
import 'package:flutter/material.dart';
import 'package:spbos/common/constants.dart';
import 'package:spbos/common/widgets/common_action_item.dart';
import 'package:spbos/common/widgets/common_space.dart';
import 'package:spbos/models/article/model_article.dart';
import 'package:spbos/screens/common/screen_camera.dart';

class AddArticleScreen extends StatefulWidget {
  const AddArticleScreen({required this.title, super.key});

  final String title;

  @override
  State<AddArticleScreen> createState() => _AddArticleScreenState();
}

class _AddArticleScreenState extends State<AddArticleScreen> {
  final _barcodeController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _aliasController = TextEditingController();
  final _priceController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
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
                                  controller: _barcodeController,
                                  keyboardType: TextInputType.number,
                                  decoration: const InputDecoration(
                                    labelText: 'Código de Barras',
                                    border: OutlineInputBorder(),
                                  ),
                                  style: const TextStyle(fontSize: 20),
                                ),
                              ),
                              ItemActionButton(
                                icon: Icons.qr_code,
                                onChange: () async {
                                  final value = await context.push<String>(
                                    const CameraScreen(),
                                  );
                                  _barcodeController.text = value ?? '';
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
                            controller: _priceController,
                            keyboardType: TextInputType.number,
                            textAlign: TextAlign.right,
                            decoration: const InputDecoration(
                              labelText: 'Precio Venta',
                              prefix: Text(r'$'),
                              border: OutlineInputBorder(),
                            ),
                            style: const TextStyle(fontSize: 20),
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
                      context.pop(
                        Article(
                          id: 1,
                          barcode: _barcodeController.text,
                          description: _descriptionController.text,
                          alias: _aliasController.text,
                          price: double.tryParse(_priceController.text),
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
}
