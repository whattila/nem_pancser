import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nem_pancser/features/buy/create_pizza/dto/pizza_property_type.dart';

import '../model/pizza_property.dart';

part 'pizza_property.dto.freezed.dart';
part 'pizza_property.dto.g.dart';

@freezed
abstract class PizzaPropertyDto with _$PizzaPropertyDto {
  const factory PizzaPropertyDto({
    required String id,
    required String name,
    required PizzaPropertyType type,
    @Default(0) int price,
  }) = _PizzaPropertyDto;

  factory PizzaPropertyDto.fromJson(Map<String, Object?> json) => _$PizzaPropertyDtoFromJson(json);
}

extension PizzaPropertyDtoToModel on PizzaPropertyDto {
  PizzaProperty toModel() {
    switch (type) {
      case PizzaPropertyType.size:
        return Size(
          id: id,
          name: name,
          price: price,
        );
      case PizzaPropertyType.sauce:
        return Sauce(
          id: id,
          name: name,
          price: price,
        );
      case PizzaPropertyType.topping:
        return Topping(
          id: id,
          name: name,
          price: price,
        );
    }
  }
}