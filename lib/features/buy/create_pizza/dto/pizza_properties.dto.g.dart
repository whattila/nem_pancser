// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pizza_properties.dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PizzaPropertiesDto _$PizzaPropertiesDtoFromJson(Map<String, dynamic> json) =>
    _PizzaPropertiesDto(
      sizes: (json['sizes'] as List<dynamic>)
          .map((e) => Size.fromJson(e as Map<String, dynamic>))
          .toList(),
      sauces: (json['sauces'] as List<dynamic>)
          .map((e) => Sauce.fromJson(e as Map<String, dynamic>))
          .toList(),
      toppings: (json['toppings'] as List<dynamic>)
          .map((e) => Topping.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$PizzaPropertiesDtoToJson(_PizzaPropertiesDto instance) =>
    <String, dynamic>{
      'sizes': instance.sizes,
      'sauces': instance.sauces,
      'toppings': instance.toppings,
    };
