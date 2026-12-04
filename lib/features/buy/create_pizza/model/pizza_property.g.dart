// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pizza_property.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Size _$SizeFromJson(Map<String, dynamic> json) => Size(
  id: json['id'] as String,
  name: json['name'] as String,
  price: (json['price'] as num?)?.toInt() ?? 0,
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$SizeToJson(Size instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'price': instance.price,
  'runtimeType': instance.$type,
};

Sauce _$SauceFromJson(Map<String, dynamic> json) => Sauce(
  id: json['id'] as String,
  name: json['name'] as String,
  price: (json['price'] as num?)?.toInt() ?? 0,
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$SauceToJson(Sauce instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'price': instance.price,
  'runtimeType': instance.$type,
};

Topping _$ToppingFromJson(Map<String, dynamic> json) => Topping(
  id: json['id'] as String,
  name: json['name'] as String,
  price: (json['price'] as num?)?.toInt() ?? 0,
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$ToppingToJson(Topping instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'price': instance.price,
  'runtimeType': instance.$type,
};
