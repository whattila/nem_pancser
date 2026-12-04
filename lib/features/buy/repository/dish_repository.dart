import 'dart:developer' as developer;

import 'package:nem_pancser/features/buy/category/model/dish_category.dart';
import 'package:nem_pancser/features/buy/create_pizza/model/pizza_property.dart';
import 'package:nem_pancser/features/buy/dish_details/model/dish/dish.dart';
import 'package:nem_pancser/features/buy/dish_details/model/dish_accessory/dish_accessory.dart';
import 'package:nem_pancser/features/buy/dish_list/model/dish_header.dart';
import 'package:nem_pancser/shared/services/pancser_client/pancser_client.dart';

import '../dish_details/dto/dish/dish.dto.dart';
import '../dish_details/dto/dish_options/dish_options.dto.dart';

class DishRepository {
  DishRepository(this._pancserClient);

  final PancserClient _pancserClient;

  final List<DishCategory> _dishCategories = [];
  final List<SideDish> _sideDishes = [];
  final List<MeatOption> _meatOptions = [];
  final List<SaladExtra> _saladExtras = [];
  final List<Size> _pizzaSizes = [];
  final List<Sauce> _pizzaSauces = [];
  final List<Topping> _pizzaToppings = [];

  Future<List<DishCategory>> getDishCategories() async {
    if (_dishCategories.isEmpty) {
      final categories = await _pancserClient.getDishCategories();
      _dishCategories.addAll(categories);
    }
    return _dishCategories;
  }

  Future<List<DishHeader>> getDishesByCategory(String categoryId) async =>
      await _pancserClient.getDishesByCategory(id: categoryId);

  Future<(Dish, List<SideDish>?, List<MeatOption>?, List<SaladExtra>?)> getDish(String dishId) async {
    final dishDto = await _pancserClient.getDish(id: dishId);
    if ((dishDto.hasMeatOption && _meatOptions.isEmpty) ||
        (dishDto.hasSideDishOption && _sideDishes.isEmpty)) {
      final dishOptionsDto = await _pancserClient.getDishOptions();
      _sideDishes.addAll(dishOptionsDto.sideDishes);
      _meatOptions.addAll(dishOptionsDto.meatOptions);
    }
    if (dishDto.hasSaladExtraOption && _saladExtras.isEmpty) {
      _saladExtras.addAll(await _pancserClient.getSaladExtras());
    }
    return (
      dishDto.toModel(),
      dishDto.hasSideDishOption ? _sideDishes : null,
      dishDto.hasMeatOption ? _meatOptions : null,
      dishDto.hasSaladExtraOption ? _saladExtras : null,
    );
  }

  Future<(List<Size>, List<Sauce>, List<Topping>)> getPizzaProperties() async {
    if (_pizzaSizes.isEmpty || _pizzaSauces.isEmpty || _pizzaToppings.isEmpty) {
      final pizzaPropertiesDto = await _pancserClient.getPizzaProperties();
      _pizzaSizes.addAll(pizzaPropertiesDto.sizes);
      _pizzaSauces.addAll(pizzaPropertiesDto.sauces);
      _pizzaToppings.addAll(pizzaPropertiesDto.toppings);
    }
    return (_pizzaSizes, _pizzaSauces, _pizzaToppings);
  }
}