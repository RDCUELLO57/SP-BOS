import 'package:freezed_annotation/freezed_annotation.dart';

part 'model_article.freezed.dart';
part 'model_article.g.dart';

@freezed
abstract class Article with _$Article {
  factory Article({
    required int id,
    required String barcode,
    required String? description,
    required String? alias,
    required double? price,
  }) = _Article;

  factory Article.fromJson(Map<String, dynamic> json) =>
      _$ArticleFromJson(json);
}
