import 'package:freezed_annotation/freezed_annotation.dart';

part 'model_app_user.freezed.dart';

part 'model_app_user.g.dart';

@freezed
abstract class AppUser with _$AppUser {
  factory AppUser({
    required String? email,
    required String? password,
    String? name,
    String? lastName,
    int? businessId,
    String? businessName,
  }) = _AppUser;

  factory AppUser.fromJson(Map<String, dynamic> json) =>
      _$AppUserFromJson(json);
}
