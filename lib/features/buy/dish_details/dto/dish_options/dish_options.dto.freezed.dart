// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dish_options.dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DishOptionsDto {

 List<SideDish> get sideDishes; List<MeatOption> get meatOptions;
/// Create a copy of DishOptionsDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DishOptionsDtoCopyWith<DishOptionsDto> get copyWith => _$DishOptionsDtoCopyWithImpl<DishOptionsDto>(this as DishOptionsDto, _$identity);

  /// Serializes this DishOptionsDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DishOptionsDto&&const DeepCollectionEquality().equals(other.sideDishes, sideDishes)&&const DeepCollectionEquality().equals(other.meatOptions, meatOptions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(sideDishes),const DeepCollectionEquality().hash(meatOptions));

@override
String toString() {
  return 'DishOptionsDto(sideDishes: $sideDishes, meatOptions: $meatOptions)';
}


}

/// @nodoc
abstract mixin class $DishOptionsDtoCopyWith<$Res>  {
  factory $DishOptionsDtoCopyWith(DishOptionsDto value, $Res Function(DishOptionsDto) _then) = _$DishOptionsDtoCopyWithImpl;
@useResult
$Res call({
 List<SideDish> sideDishes, List<MeatOption> meatOptions
});




}
/// @nodoc
class _$DishOptionsDtoCopyWithImpl<$Res>
    implements $DishOptionsDtoCopyWith<$Res> {
  _$DishOptionsDtoCopyWithImpl(this._self, this._then);

  final DishOptionsDto _self;
  final $Res Function(DishOptionsDto) _then;

/// Create a copy of DishOptionsDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sideDishes = null,Object? meatOptions = null,}) {
  return _then(_self.copyWith(
sideDishes: null == sideDishes ? _self.sideDishes : sideDishes // ignore: cast_nullable_to_non_nullable
as List<SideDish>,meatOptions: null == meatOptions ? _self.meatOptions : meatOptions // ignore: cast_nullable_to_non_nullable
as List<MeatOption>,
  ));
}

}


/// Adds pattern-matching-related methods to [DishOptionsDto].
extension DishOptionsDtoPatterns on DishOptionsDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DishOptionsDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DishOptionsDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DishOptionsDto value)  $default,){
final _that = this;
switch (_that) {
case _DishOptionsDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DishOptionsDto value)?  $default,){
final _that = this;
switch (_that) {
case _DishOptionsDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<SideDish> sideDishes,  List<MeatOption> meatOptions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DishOptionsDto() when $default != null:
return $default(_that.sideDishes,_that.meatOptions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<SideDish> sideDishes,  List<MeatOption> meatOptions)  $default,) {final _that = this;
switch (_that) {
case _DishOptionsDto():
return $default(_that.sideDishes,_that.meatOptions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<SideDish> sideDishes,  List<MeatOption> meatOptions)?  $default,) {final _that = this;
switch (_that) {
case _DishOptionsDto() when $default != null:
return $default(_that.sideDishes,_that.meatOptions);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DishOptionsDto implements DishOptionsDto {
  const _DishOptionsDto({required final  List<SideDish> sideDishes, required final  List<MeatOption> meatOptions}): _sideDishes = sideDishes,_meatOptions = meatOptions;
  factory _DishOptionsDto.fromJson(Map<String, dynamic> json) => _$DishOptionsDtoFromJson(json);

 final  List<SideDish> _sideDishes;
@override List<SideDish> get sideDishes {
  if (_sideDishes is EqualUnmodifiableListView) return _sideDishes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sideDishes);
}

 final  List<MeatOption> _meatOptions;
@override List<MeatOption> get meatOptions {
  if (_meatOptions is EqualUnmodifiableListView) return _meatOptions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_meatOptions);
}


/// Create a copy of DishOptionsDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DishOptionsDtoCopyWith<_DishOptionsDto> get copyWith => __$DishOptionsDtoCopyWithImpl<_DishOptionsDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DishOptionsDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DishOptionsDto&&const DeepCollectionEquality().equals(other._sideDishes, _sideDishes)&&const DeepCollectionEquality().equals(other._meatOptions, _meatOptions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_sideDishes),const DeepCollectionEquality().hash(_meatOptions));

@override
String toString() {
  return 'DishOptionsDto(sideDishes: $sideDishes, meatOptions: $meatOptions)';
}


}

/// @nodoc
abstract mixin class _$DishOptionsDtoCopyWith<$Res> implements $DishOptionsDtoCopyWith<$Res> {
  factory _$DishOptionsDtoCopyWith(_DishOptionsDto value, $Res Function(_DishOptionsDto) _then) = __$DishOptionsDtoCopyWithImpl;
@override @useResult
$Res call({
 List<SideDish> sideDishes, List<MeatOption> meatOptions
});




}
/// @nodoc
class __$DishOptionsDtoCopyWithImpl<$Res>
    implements _$DishOptionsDtoCopyWith<$Res> {
  __$DishOptionsDtoCopyWithImpl(this._self, this._then);

  final _DishOptionsDto _self;
  final $Res Function(_DishOptionsDto) _then;

/// Create a copy of DishOptionsDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sideDishes = null,Object? meatOptions = null,}) {
  return _then(_DishOptionsDto(
sideDishes: null == sideDishes ? _self._sideDishes : sideDishes // ignore: cast_nullable_to_non_nullable
as List<SideDish>,meatOptions: null == meatOptions ? _self._meatOptions : meatOptions // ignore: cast_nullable_to_non_nullable
as List<MeatOption>,
  ));
}


}

// dart format on
