import 'package:freezed_annotation/freezed_annotation.dart';

import '../../create_pizza/model/pizza_property.dart';
import '../../dish_details/model/dish/dish.dart';
import '../../dish_details/model/dish_accessory/dish_accessory.dart';

part 'cart_item.freezed.dart';

@freezed
sealed class CartItem with _$CartItem {
  const CartItem._();

  const factory CartItem.pizza({
    required Size size,
    required Sauce sauce,
    @Default({}) Set<Topping> toppings,
    required int amount
  }) = Pizza;

  const factory CartItem.dishWithOptions({
    required Dish dish,
    SideDish? selectedSideDish,
    MeatOption? selectedMeatOption,
    @Default({}) Set<SaladExtra> selectedSaladExtras,
    required int amount
  }) = DishWithOptions;

  int get price =>
      amount *
      when(
        pizza: (size, sauce, toppings, _)
          => size.price + sauce.price + toppings.fold(0, (sum, t) => sum + t.price),
        dishWithOptions: (dish, selectedSideDish, selectedMeatOption,selectedSaladExtras,  _)
          => dish.price + (selectedSideDish?.price ?? 0) + (selectedMeatOption?.price ?? 0) + selectedSaladExtras.fold(0, (sum, se) => sum + se.price),
      );

  String get displayName =>
      when(
        pizza: (size, _, _, _) => 'Pizza, ${size.name}',
        dishWithOptions: (dish, _, _, _, _) => dish.name
      );

  List<String> get extraDetails =>
      when(
        pizza: (_, sauce, toppings, _)
          => [
            'Alap: ${sauce.name}',
            'Feltétek: ${toppings.map((t) => t.name).join(', ')}'
          ],
        dishWithOptions: (dish, selectedSideDish, selectedMeatOption,selectedSaladExtras,  _)
          => [
            if (selectedSideDish != null) 'Köret: ${selectedSideDish.name}',
            if (selectedMeatOption != null) 'Húsféle: ${selectedMeatOption.name}',
            if (selectedSaladExtras.isNotEmpty) '+ ${selectedSaladExtras.map((se) => se.name).join(', ')}'
          ]
      );
}