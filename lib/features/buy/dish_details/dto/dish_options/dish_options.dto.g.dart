// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dish_options.dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DishOptionsDto _$DishOptionsDtoFromJson(Map<String, dynamic> json) =>
    _DishOptionsDto(
      sideDishes: (json['sideDishes'] as List<dynamic>)
          .map((e) => SideDish.fromJson(e as Map<String, dynamic>))
          .toList(),
      meatOptions: (json['meatOptions'] as List<dynamic>)
          .map((e) => MeatOption.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DishOptionsDtoToJson(_DishOptionsDto instance) =>
    <String, dynamic>{
      'sideDishes': instance.sideDishes,
      'meatOptions': instance.meatOptions,
    };
