// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pizza_property.dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PizzaPropertyDto {

 String get id; String get name; PizzaPropertyType get type; int get price;
/// Create a copy of PizzaPropertyDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PizzaPropertyDtoCopyWith<PizzaPropertyDto> get copyWith => _$PizzaPropertyDtoCopyWithImpl<PizzaPropertyDto>(this as PizzaPropertyDto, _$identity);

  /// Serializes this PizzaPropertyDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PizzaPropertyDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.type, type) || other.type == type)&&(identical(other.price, price) || other.price == price));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,type,price);

@override
String toString() {
  return 'PizzaPropertyDto(id: $id, name: $name, type: $type, price: $price)';
}


}

/// @nodoc
abstract mixin class $PizzaPropertyDtoCopyWith<$Res>  {
  factory $PizzaPropertyDtoCopyWith(PizzaPropertyDto value, $Res Function(PizzaPropertyDto) _then) = _$PizzaPropertyDtoCopyWithImpl;
@useResult
$Res call({
 String id, String name, PizzaPropertyType type, int price
});




}
/// @nodoc
class _$PizzaPropertyDtoCopyWithImpl<$Res>
    implements $PizzaPropertyDtoCopyWith<$Res> {
  _$PizzaPropertyDtoCopyWithImpl(this._self, this._then);

  final PizzaPropertyDto _self;
  final $Res Function(PizzaPropertyDto) _then;

/// Create a copy of PizzaPropertyDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? type = null,Object? price = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as PizzaPropertyType,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PizzaPropertyDto].
extension PizzaPropertyDtoPatterns on PizzaPropertyDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PizzaPropertyDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PizzaPropertyDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PizzaPropertyDto value)  $default,){
final _that = this;
switch (_that) {
case _PizzaPropertyDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PizzaPropertyDto value)?  $default,){
final _that = this;
switch (_that) {
case _PizzaPropertyDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  PizzaPropertyType type,  int price)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PizzaPropertyDto() when $default != null:
return $default(_that.id,_that.name,_that.type,_that.price);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  PizzaPropertyType type,  int price)  $default,) {final _that = this;
switch (_that) {
case _PizzaPropertyDto():
return $default(_that.id,_that.name,_that.type,_that.price);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  PizzaPropertyType type,  int price)?  $default,) {final _that = this;
switch (_that) {
case _PizzaPropertyDto() when $default != null:
return $default(_that.id,_that.name,_that.type,_that.price);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PizzaPropertyDto implements PizzaPropertyDto {
  const _PizzaPropertyDto({required this.id, required this.name, required this.type, this.price = 0});
  factory _PizzaPropertyDto.fromJson(Map<String, dynamic> json) => _$PizzaPropertyDtoFromJson(json);

@override final  String id;
@override final  String name;
@override final  PizzaPropertyType type;
@override@JsonKey() final  int price;

/// Create a copy of PizzaPropertyDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PizzaPropertyDtoCopyWith<_PizzaPropertyDto> get copyWith => __$PizzaPropertyDtoCopyWithImpl<_PizzaPropertyDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PizzaPropertyDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PizzaPropertyDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.type, type) || other.type == type)&&(identical(other.price, price) || other.price == price));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,type,price);

@override
String toString() {
  return 'PizzaPropertyDto(id: $id, name: $name, type: $type, price: $price)';
}


}

/// @nodoc
abstract mixin class _$PizzaPropertyDtoCopyWith<$Res> implements $PizzaPropertyDtoCopyWith<$Res> {
  factory _$PizzaPropertyDtoCopyWith(_PizzaPropertyDto value, $Res Function(_PizzaPropertyDto) _then) = __$PizzaPropertyDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, PizzaPropertyType type, int price
});




}
/// @nodoc
class __$PizzaPropertyDtoCopyWithImpl<$Res>
    implements _$PizzaPropertyDtoCopyWith<$Res> {
  __$PizzaPropertyDtoCopyWithImpl(this._self, this._then);

  final _PizzaPropertyDto _self;
  final $Res Function(_PizzaPropertyDto) _then;

/// Create a copy of PizzaPropertyDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? type = null,Object? price = null,}) {
  return _then(_PizzaPropertyDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as PizzaPropertyType,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
