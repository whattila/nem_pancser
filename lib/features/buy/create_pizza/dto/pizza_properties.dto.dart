import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nem_pancser/features/buy/create_pizza/model/pizza_property.dart';

part 'pizza_properties.dto.freezed.dart';
part 'pizza_properties.dto.g.dart';

@freezed
abstract class PizzaPropertiesDto with _$PizzaPropertiesDto {
  const factory PizzaPropertiesDto({
    required List<Size> sizes,
    required List<Sauce> sauces,
    required List<Topping> toppings,
  }) = _PizzaPropertiesDto;

  factory PizzaPropertiesDto.fromJson(Map<String, Object?> json) => _$PizzaPropertiesDtoFromJson(json);
}