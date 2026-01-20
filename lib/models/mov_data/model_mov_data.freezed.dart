// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'model_mov_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MovData {

 int get data1; String get data2; String get data3; String get data4;
/// Create a copy of MovData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MovDataCopyWith<MovData> get copyWith => _$MovDataCopyWithImpl<MovData>(this as MovData, _$identity);

  /// Serializes this MovData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MovData&&(identical(other.data1, data1) || other.data1 == data1)&&(identical(other.data2, data2) || other.data2 == data2)&&(identical(other.data3, data3) || other.data3 == data3)&&(identical(other.data4, data4) || other.data4 == data4));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,data1,data2,data3,data4);

@override
String toString() {
  return 'MovData(data1: $data1, data2: $data2, data3: $data3, data4: $data4)';
}


}

/// @nodoc
abstract mixin class $MovDataCopyWith<$Res>  {
  factory $MovDataCopyWith(MovData value, $Res Function(MovData) _then) = _$MovDataCopyWithImpl;
@useResult
$Res call({
 int data1, String data2, String data3, String data4
});




}
/// @nodoc
class _$MovDataCopyWithImpl<$Res>
    implements $MovDataCopyWith<$Res> {
  _$MovDataCopyWithImpl(this._self, this._then);

  final MovData _self;
  final $Res Function(MovData) _then;

/// Create a copy of MovData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? data1 = null,Object? data2 = null,Object? data3 = null,Object? data4 = null,}) {
  return _then(_self.copyWith(
data1: null == data1 ? _self.data1 : data1 // ignore: cast_nullable_to_non_nullable
as int,data2: null == data2 ? _self.data2 : data2 // ignore: cast_nullable_to_non_nullable
as String,data3: null == data3 ? _self.data3 : data3 // ignore: cast_nullable_to_non_nullable
as String,data4: null == data4 ? _self.data4 : data4 // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [MovData].
extension MovDataPatterns on MovData {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MovData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MovData() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MovData value)  $default,){
final _that = this;
switch (_that) {
case _MovData():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MovData value)?  $default,){
final _that = this;
switch (_that) {
case _MovData() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int data1,  String data2,  String data3,  String data4)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MovData() when $default != null:
return $default(_that.data1,_that.data2,_that.data3,_that.data4);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int data1,  String data2,  String data3,  String data4)  $default,) {final _that = this;
switch (_that) {
case _MovData():
return $default(_that.data1,_that.data2,_that.data3,_that.data4);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int data1,  String data2,  String data3,  String data4)?  $default,) {final _that = this;
switch (_that) {
case _MovData() when $default != null:
return $default(_that.data1,_that.data2,_that.data3,_that.data4);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MovData implements MovData {
   _MovData({required this.data1, required this.data2, required this.data3, required this.data4});
  factory _MovData.fromJson(Map<String, dynamic> json) => _$MovDataFromJson(json);

@override final  int data1;
@override final  String data2;
@override final  String data3;
@override final  String data4;

/// Create a copy of MovData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MovDataCopyWith<_MovData> get copyWith => __$MovDataCopyWithImpl<_MovData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MovDataToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MovData&&(identical(other.data1, data1) || other.data1 == data1)&&(identical(other.data2, data2) || other.data2 == data2)&&(identical(other.data3, data3) || other.data3 == data3)&&(identical(other.data4, data4) || other.data4 == data4));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,data1,data2,data3,data4);

@override
String toString() {
  return 'MovData(data1: $data1, data2: $data2, data3: $data3, data4: $data4)';
}


}

/// @nodoc
abstract mixin class _$MovDataCopyWith<$Res> implements $MovDataCopyWith<$Res> {
  factory _$MovDataCopyWith(_MovData value, $Res Function(_MovData) _then) = __$MovDataCopyWithImpl;
@override @useResult
$Res call({
 int data1, String data2, String data3, String data4
});




}
/// @nodoc
class __$MovDataCopyWithImpl<$Res>
    implements _$MovDataCopyWith<$Res> {
  __$MovDataCopyWithImpl(this._self, this._then);

  final _MovData _self;
  final $Res Function(_MovData) _then;

/// Create a copy of MovData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data1 = null,Object? data2 = null,Object? data3 = null,Object? data4 = null,}) {
  return _then(_MovData(
data1: null == data1 ? _self.data1 : data1 // ignore: cast_nullable_to_non_nullable
as int,data2: null == data2 ? _self.data2 : data2 // ignore: cast_nullable_to_non_nullable
as String,data3: null == data3 ? _self.data3 : data3 // ignore: cast_nullable_to_non_nullable
as String,data4: null == data4 ? _self.data4 : data4 // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
