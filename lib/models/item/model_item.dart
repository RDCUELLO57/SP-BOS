import 'package:freezed_annotation/freezed_annotation.dart';

part 'model_item.freezed.dart';
part 'model_item.g.dart';

@freezed
abstract class Item with _$Item {
  factory Item({
    required int id,
    required String barcode,
    required String? description,
    required String? alias,
    required double? price,
    required int quantity,
    required double total,
  }) = _Item;

  factory Item.fromJson(Map<String, dynamic> json) =>
      _$ItemFromJson(json);
}
