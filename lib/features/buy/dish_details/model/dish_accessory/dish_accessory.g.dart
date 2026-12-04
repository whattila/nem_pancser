// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dish_accessory.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SideDish _$SideDishFromJson(Map<String, dynamic> json) => SideDish(
  id: json['id'] as String,
  name: json['name'] as String,
  price: (json['price'] as num?)?.toInt() ?? 0,
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$SideDishToJson(SideDish instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'price': instance.price,
  'runtimeType': instance.$type,
};

MeatOption _$MeatOptionFromJson(Map<String, dynamic> json) => MeatOption(
  id: json['id'] as String,
  name: json['name'] as String,
  price: (json['price'] as num?)?.toInt() ?? 0,
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$MeatOptionToJson(MeatOption instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'price': instance.price,
      'runtimeType': instance.$type,
    };

SaladExtra _$SaladExtraFromJson(Map<String, dynamic> json) => SaladExtra(
  id: json['id'] as String,
  name: json['name'] as String,
  price: (json['price'] as num?)?.toInt() ?? 0,
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$SaladExtraToJson(SaladExtra instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'price': instance.price,
      'runtimeType': instance.$type,
    };
