import 'dart:io';

import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

enum HomeRegisterSection implements HomeSection {
  uploadRegister(
    title: 'Aporte de\nCaja',
    icon: Icons.upload,
    colors: [
      Color(0xFFD38312),
      Color(0xFFA83279),
    ],
  ),
  withdrawRegister(
    title: 'Retiro de\nCaja',
    icon: Icons.download,
    colors: [
      Color(0xFFD38312),
      Color(0xFFA83279),
    ],
  ),
  paymentProviders(
    title: 'Pago a\nProveedores',
    icon: Icons.payments_outlined,
    colors: [
      Color(0xFFD38312),
      Color(0xFFA83279),
    ],
  ),
  controlRegister(
    title: 'Control de\nCaja',
    icon: Icons.fact_check_outlined,
    colors: [
      Color(0xFFD38312),
      Color(0xFFA83279),
    ],
  );

  const HomeRegisterSection({
    required this.title,
    required this.icon,
    required this.colors,
  });

  @override
  final String title;
  @override
  final IconData icon;
  @override
  final List<Color> colors;
}

enum HomeProvidersSection implements HomeSection {
  inReceipt(
    title: 'Ingreso de\nFacturas',
    icon: Icons.price_check,
    colors: [
      Color(0xFFD38312),
      Color(0xFFA83279),
    ],
  ),
  inArticles(
    title: 'Ingreso de\nArtículos',
    icon: Icons.add_shopping_cart_rounded,
    colors: [
      Color(0xFFD38312),
      Color(0xFFA83279),
    ],
  );

  const HomeProvidersSection({
    required this.title,
    required this.icon,
    required this.colors,
  });

  @override
  final String title;
  @override
  final IconData icon;
  @override
  final List<Color> colors;
}

enum HomeStockSection implements HomeSection {
  stockControl(
    title: 'Control de\nStock',
    icon: Icons.checklist_rtl_rounded,
    colors: [
      Color(0xFFD38312),
      Color(0xFFA83279),
    ],
  ),
  outArticle(
    title: 'Egreso de\nArticulos',
    icon: Icons.outbox_rounded,
    colors: [
      Color(0xFFD38312),
      Color(0xFFA83279),
    ],
  ),
  inArticle(
    title: 'Ingreso de Articulos',
    icon: Icons.move_to_inbox_rounded,
    colors: [
      Color(0xFFD38312),
      Color(0xFFA83279),
    ],
  );

  const HomeStockSection({
    required this.title,
    required this.icon,
    required this.colors,
  });

  @override
  final String title;
  @override
  final IconData icon;
  @override
  final List<Color> colors;
}

enum HomeSellSection implements HomeSection {
  openRegister(
    title: 'Apertura de\nCaja',
    icon: Icons.open_in_browser_rounded,
    colors: [
      Color(0xFFD38312),
      Color(0xFFA83279),
    ],
  ),
  sellingPoint(
    title: 'Punto de\nVenta',
    icon: Icons.store_mall_directory_rounded,
    colors: [
      Color(0xFFD38312),
      Color(0xFFA83279),
    ],
  ),
  closingRegister(
    title: 'Cierre de Caja',
    icon: Icons.close,
    colors: [
      Color(0xFFD38312),
      Color(0xFFA83279),
    ],
  );

  const HomeSellSection({
    required this.title,
    required this.icon,
    required this.colors,
  });

  @override
  final String title;
  @override
  final IconData icon;
  @override
  final List<Color> colors;
}

enum HomeMenuSection implements HomeSection {
  sellingSection(
    title: 'Punto de\nVenta',
    icon: Icons.store_mall_directory_rounded,
    colors: [
      Color(0xFF43cea2),
      Color(0xFF185a9d),
    ],
  ),
  providersProducts(
    title: 'Ingreso Articulos\nProveedor',
    icon: Icons.add_shopping_cart_rounded,
    colors: [
      Color(0xFF43cea2),
      Color(0xFF185a9d),
    ],
  ),
  movementRegister(
    title: 'Movimiento\nde Caja',
    icon: Icons.move_up_rounded,
    colors: [
      Color(0xFF43cea2),
      Color(0xFF185a9d),
    ],
  ),
  stock(
    title: 'Stock',
    icon: Icons.format_list_numbered_rounded,
    colors: [
      Color(0xFF43cea2),
      Color(0xFF185a9d),
    ],
  ),
  dataDownload(
    title: 'Recibir Datos',
    icon: Icons.cloud_download_outlined,
    colors: [
      Color(0xFF43cea2),
      Color(0xFF185a9d),
    ],
  ),
  dataUpload(
    title: 'Enviar Datos',
    icon: Icons.cloud_upload_outlined,
    colors: [
      Color(0xFF43cea2),
      Color(0xFF185a9d),
    ],
  );

  const HomeMenuSection({
    required this.title,
    required this.icon,
    required this.colors,
  });

  @override
  final String title;
  @override
  final IconData icon;
  @override
  final List<Color> colors;
}

interface class HomeSection {
  HomeSection({required this.title, required this.icon, required this.colors});

  final String title;
  final IconData icon;
  final List<Color> colors;
}

String currencyFormat(String value) {
  return NumberFormat.currency(
    locale: 'es',
    name: 'ARS',
  ).format(double.parse(value));
}

String currencyFormatList(List<double> list) {
  return NumberFormat.currency(
    locale: 'es',
    name: 'ARS',
    decimalDigits: 2,
  ).format(list.isEmpty ? 0 : list.sum);
}

TextEditingValue formatCurrency(String value) {
  final formatted = currencyFormat(value);
  final text = '\$$formatted';
  return TextEditingValue(
    text: text,
    selection: TextSelection.collapsed(offset: text.length),
  );
}

TextEditingValue formatCurrencyList(List<double> list) {
  final formatted = currencyFormatList(list);
  final text = '\$$formatted';
  return TextEditingValue(
    text: text,
    selection: TextSelection.collapsed(offset: text.length),
  );
}

bool isDesktop() => Platform.isMacOS || Platform.isWindows || Platform.isLinux;
