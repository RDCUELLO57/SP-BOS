// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'model_app_user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AppUser _$AppUserFromJson(Map<String, dynamic> json) => _AppUser(
  email: json['email'] as String?,
  password: json['password'] as String?,
  name: json['name'] as String?,
  lastName: json['lastName'] as String?,
  businessId: (json['businessId'] as num?)?.toInt(),
  businessName: json['businessName'] as String?,
);

Map<String, dynamic> _$AppUserToJson(_AppUser instance) => <String, dynamic>{
  'email': instance.email,
  'password': instance.password,
  'name': instance.name,
  'lastName': instance.lastName,
  'businessId': instance.businessId,
  'businessName': instance.businessName,
};
