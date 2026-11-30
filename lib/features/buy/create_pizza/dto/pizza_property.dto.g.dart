// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pizza_property.dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PizzaPropertyDto _$PizzaPropertyDtoFromJson(Map<String, dynamic> json) =>
    _PizzaPropertyDto(
      id: json['id'] as String,
      name: json['name'] as String,
      type: $enumDecode(_$PizzaPropertyTypeEnumMap, json['type']),
      price: (json['price'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$PizzaPropertyDtoToJson(_PizzaPropertyDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'type': _$PizzaPropertyTypeEnumMap[instance.type]!,
      'price': instance.price,
    };

const _$PizzaPropertyTypeEnumMap = {
  PizzaPropertyType.size: 'size',
  PizzaPropertyType.sauce: 'sauce',
  PizzaPropertyType.topping: 'topping',
};
