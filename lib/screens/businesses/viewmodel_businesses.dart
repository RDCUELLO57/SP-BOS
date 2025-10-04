import 'package:flutter/foundation.dart';
import 'package:spbos/models/business/model_business.dart';

class BusinessesViewModel extends ChangeNotifier {
  final List<Business> _businesses = [
    Business(id: 1, name: 'Supermercado'),
    Business(id: 2, name: 'Peluqueria'),
    Business(id: 2, name: 'El Chino'),
  ];

  List<Business> get businesses => _businesses;

  void setBusinesses(List<Business> businesses) {
    if (listEquals(_businesses, businesses)) return;
    _businesses
      ..clear()
      ..addAll(businesses);
    notifyListeners();
  }
}
