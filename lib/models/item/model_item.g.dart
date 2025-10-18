// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'model_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Item _$ItemFromJson(Map<String, dynamic> json) => _Item(
  id: (json['id'] as num).toInt(),
  barcode: json['barcode'] as String,
  description: json['description'] as String?,
  alias: json['alias'] as String?,
  price: (json['price'] as num?)?.toDouble(),
  quantity: (json['quantity'] as num).toInt(),
  total: (json['total'] as num).toDouble(),
);

Map<String, dynamic> _$ItemToJson(_Item instance) => <String, dynamic>{
  'id': instance.id,
  'barcode': instance.barcode,
  'description': instance.description,
  'alias': instance.alias,
  'price': instance.price,
  'quantity': instance.quantity,
  'total': instance.total,
};
