import 'package:freezed_annotation/freezed_annotation.dart';

part 'model_mov_data.freezed.dart';

part 'model_mov_data.g.dart';

@freezed
abstract class MovData with _$MovData {
  factory MovData({
    required int data1,
    required String data2,
    required String data3,
    required String data4,
  }) = _MovData;

  factory MovData.fromJson(Map<String, dynamic> json) =>
      _$MovDataFromJson(json);
}