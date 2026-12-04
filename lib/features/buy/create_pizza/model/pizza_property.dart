import 'package:freezed_annotation/freezed_annotation.dart';

part 'pizza_property.freezed.dart';
part 'pizza_property.g.dart';

@freezed
sealed class PizzaProperty with _$PizzaProperty {
  const factory PizzaProperty.size({
    required String id,
    required String name,
    @Default(0) int price,
  }) = Size;

  const factory PizzaProperty.sauce({
    required String id,
    required String name,
    @Default(0) int price,
  }) = Sauce;

  const factory PizzaProperty.topping({
    required String id,
    required String name,
    @Default(0) int price,
  }) = Topping;

  factory PizzaProperty.fromJson(Map<String, dynamic> json) => _$PizzaPropertyFromJson(json);
}