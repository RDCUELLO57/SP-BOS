import 'package:freezed_annotation/freezed_annotation.dart';

part 'model_user.freezed.dart';
part 'model_user.g.dart';

@freezed
abstract class User with _$User {
  factory User({
    required int id,
    required String name,
    required String lastName,
    required String email,
  }) = _User;

  factory User.fromJson(Map<String,dynamic> json) => _$UserFromJson(json);
}
