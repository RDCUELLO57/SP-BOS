import 'package:freezed_annotation/freezed_annotation.dart';

part 'model_business.freezed.dart';
part 'model_business.g.dart';

@freezed
abstract class Business with _$Business {
  factory Business({
    required int id,
    required String name,
  }) = _Business;

  factory Business.fromJson(Map<String, dynamic> json) =>
      _$BusinessFromJson(json);
}
