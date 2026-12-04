// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pizza_properties.dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PizzaPropertiesDto {

 List<Size> get sizes; List<Sauce> get sauces; List<Topping> get toppings;
/// Create a copy of PizzaPropertiesDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PizzaPropertiesDtoCopyWith<PizzaPropertiesDto> get copyWith => _$PizzaPropertiesDtoCopyWithImpl<PizzaPropertiesDto>(this as PizzaPropertiesDto, _$identity);

  /// Serializes this PizzaPropertiesDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PizzaPropertiesDto&&const DeepCollectionEquality().equals(other.sizes, sizes)&&const DeepCollectionEquality().equals(other.sauces, sauces)&&const DeepCollectionEquality().equals(other.toppings, toppings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(sizes),const DeepCollectionEquality().hash(sauces),const DeepCollectionEquality().hash(toppings));

@override
String toString() {
  return 'PizzaPropertiesDto(sizes: $sizes, sauces: $sauces, toppings: $toppings)';
}


}

/// @nodoc
abstract mixin class $PizzaPropertiesDtoCopyWith<$Res>  {
  factory $PizzaPropertiesDtoCopyWith(PizzaPropertiesDto value, $Res Function(PizzaPropertiesDto) _then) = _$PizzaPropertiesDtoCopyWithImpl;
@useResult
$Res call({
 List<Size> sizes, List<Sauce> sauces, List<Topping> toppings
});




}
/// @nodoc
class _$PizzaPropertiesDtoCopyWithImpl<$Res>
    implements $PizzaPropertiesDtoCopyWith<$Res> {
  _$PizzaPropertiesDtoCopyWithImpl(this._self, this._then);

  final PizzaPropertiesDto _self;
  final $Res Function(PizzaPropertiesDto) _then;

/// Create a copy of PizzaPropertiesDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sizes = null,Object? sauces = null,Object? toppings = null,}) {
  return _then(_self.copyWith(
sizes: null == sizes ? _self.sizes : sizes // ignore: cast_nullable_to_non_nullable
as List<Size>,sauces: null == sauces ? _self.sauces : sauces // ignore: cast_nullable_to_non_nullable
as List<Sauce>,toppings: null == toppings ? _self.toppings : toppings // ignore: cast_nullable_to_non_nullable
as List<Topping>,
  ));
}

}


/// Adds pattern-matching-related methods to [PizzaPropertiesDto].
extension PizzaPropertiesDtoPatterns on PizzaPropertiesDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PizzaPropertiesDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PizzaPropertiesDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PizzaPropertiesDto value)  $default,){
final _that = this;
switch (_that) {
case _PizzaPropertiesDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PizzaPropertiesDto value)?  $default,){
final _that = this;
switch (_that) {
case _PizzaPropertiesDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Size> sizes,  List<Sauce> sauces,  List<Topping> toppings)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PizzaPropertiesDto() when $default != null:
return $default(_that.sizes,_that.sauces,_that.toppings);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Size> sizes,  List<Sauce> sauces,  List<Topping> toppings)  $default,) {final _that = this;
switch (_that) {
case _PizzaPropertiesDto():
return $default(_that.sizes,_that.sauces,_that.toppings);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Size> sizes,  List<Sauce> sauces,  List<Topping> toppings)?  $default,) {final _that = this;
switch (_that) {
case _PizzaPropertiesDto() when $default != null:
return $default(_that.sizes,_that.sauces,_that.toppings);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PizzaPropertiesDto implements PizzaPropertiesDto {
  const _PizzaPropertiesDto({required final  List<Size> sizes, required final  List<Sauce> sauces, required final  List<Topping> toppings}): _sizes = sizes,_sauces = sauces,_toppings = toppings;
  factory _PizzaPropertiesDto.fromJson(Map<String, dynamic> json) => _$PizzaPropertiesDtoFromJson(json);

 final  List<Size> _sizes;
@override List<Size> get sizes {
  if (_sizes is EqualUnmodifiableListView) return _sizes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sizes);
}

 final  List<Sauce> _sauces;
@override List<Sauce> get sauces {
  if (_sauces is EqualUnmodifiableListView) return _sauces;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sauces);
}

 final  List<Topping> _toppings;
@override List<Topping> get toppings {
  if (_toppings is EqualUnmodifiableListView) return _toppings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_toppings);
}


/// Create a copy of PizzaPropertiesDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PizzaPropertiesDtoCopyWith<_PizzaPropertiesDto> get copyWith => __$PizzaPropertiesDtoCopyWithImpl<_PizzaPropertiesDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PizzaPropertiesDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PizzaPropertiesDto&&const DeepCollectionEquality().equals(other._sizes, _sizes)&&const DeepCollectionEquality().equals(other._sauces, _sauces)&&const DeepCollectionEquality().equals(other._toppings, _toppings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_sizes),const DeepCollectionEquality().hash(_sauces),const DeepCollectionEquality().hash(_toppings));

@override
String toString() {
  return 'PizzaPropertiesDto(sizes: $sizes, sauces: $sauces, toppings: $toppings)';
}


}

/// @nodoc
abstract mixin class _$PizzaPropertiesDtoCopyWith<$Res> implements $PizzaPropertiesDtoCopyWith<$Res> {
  factory _$PizzaPropertiesDtoCopyWith(_PizzaPropertiesDto value, $Res Function(_PizzaPropertiesDto) _then) = __$PizzaPropertiesDtoCopyWithImpl;
@override @useResult
$Res call({
 List<Size> sizes, List<Sauce> sauces, List<Topping> toppings
});




}
/// @nodoc
class __$PizzaPropertiesDtoCopyWithImpl<$Res>
    implements _$PizzaPropertiesDtoCopyWith<$Res> {
  __$PizzaPropertiesDtoCopyWithImpl(this._self, this._then);

  final _PizzaPropertiesDto _self;
  final $Res Function(_PizzaPropertiesDto) _then;

/// Create a copy of PizzaPropertiesDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sizes = null,Object? sauces = null,Object? toppings = null,}) {
  return _then(_PizzaPropertiesDto(
sizes: null == sizes ? _self._sizes : sizes // ignore: cast_nullable_to_non_nullable
as List<Size>,sauces: null == sauces ? _self._sauces : sauces // ignore: cast_nullable_to_non_nullable
as List<Sauce>,toppings: null == toppings ? _self._toppings : toppings // ignore: cast_nullable_to_non_nullable
as List<Topping>,
  ));
}


}

// dart format on
