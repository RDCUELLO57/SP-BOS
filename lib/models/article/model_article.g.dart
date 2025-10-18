// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'model_article.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Article _$ArticleFromJson(Map<String, dynamic> json) => _Article(
  id: (json['id'] as num).toInt(),
  barcode: json['barcode'] as String,
  description: json['description'] as String?,
  alias: json['alias'] as String?,
  price: (json['price'] as num?)?.toDouble(),
);

Map<String, dynamic> _$ArticleToJson(_Article instance) => <String, dynamic>{
  'id': instance.id,
  'barcode': instance.barcode,
  'description': instance.description,
  'alias': instance.alias,
  'price': instance.price,
};
