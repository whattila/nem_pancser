import 'package:ecache/ecache.dart';
import 'package:nem_pancser/features/buy/category/model/dish_category.dart';
import 'package:nem_pancser/features/buy/create_pizza/model/pizza_property.dart';
import 'package:nem_pancser/features/buy/dish_details/model/dish/dish.dart';
import 'package:nem_pancser/features/buy/dish_details/model/dish_accessory/dish_accessory.dart';
import 'package:nem_pancser/features/buy/dish_list/model/dish_header.dart';
import 'package:nem_pancser/shared/services/pancser_client/pancser_client.dart';

import '../create_pizza/dto/pizza_properties.dto.dart';
import '../dish_details/dto/dish/dish.dto.dart';
import '../dish_details/dto/dish_options/dish_options.dto.dart';

class DishRepository {
  DishRepository(this._pancserClient);

  static const _shortTtl = Duration(minutes: 10);
  static const _longTtl = Duration(minutes: 45);

  static ExpirationCache<String, T> _fixedElementCache<T extends Object>() =>
      ExpirationCache<String, T>(capacity: 1, expiration: _longTtl);

  final _dishCategories = _fixedElementCache<List<DishCategory>>();
  final _dishOptions = _fixedElementCache<DishOptionsDto>();
  final _saladExtras = _fixedElementCache<List<SaladExtra>>();
  final _pizzaProperties = _fixedElementCache<PizzaPropertiesDto>();
  final _dishLists = ExpirationCache<String, List<DishHeader>>(
    capacity: 20,
    expiration: _shortTtl,
  );
  final _dishes = ExpirationCache<String, DishDto>(
    capacity: 100,
    expiration: _shortTtl,
  );

  final PancserClient _pancserClient;

  Future<List<DishCategory>> getDishCategories() =>
    _dishCategories.getOrProduce(
      'dishCategories',
      (_) async => List.unmodifiable(
        await _pancserClient.getDishCategories(),
      ),
    );

  Future<List<DishHeader>> getDishesByCategory(String categoryId) =>
    _dishLists.getOrProduce(
      categoryId,
      (id) async => List.unmodifiable(
        await _pancserClient.getDishesByCategory(id: id)
      ),
    );

  Future<(Dish, List<SideDish>?, List<MeatOption>?, List<SaladExtra>?)> getDish(String dishId) async {
    final dishDto = await _dishes.getOrProduce(
      dishId,
      (id) => _pancserClient.getDish(id: id),
    );

    List<SideDish>? sideDishes;
    List<MeatOption>? meatOptions;
    List<SaladExtra>? saladExtras;

    if (dishDto.hasSideDishOption || dishDto.hasMeatOption) {
      final options = await _dishOptions.getOrProduce(
        'dishOptions',
        (_) => _pancserClient.getDishOptions(),
      );
      if (dishDto.hasSideDishOption) {
        sideDishes = List.unmodifiable(options.sideDishes);
      }
      if (dishDto.hasMeatOption) {
        meatOptions = List.unmodifiable(options.meatOptions);
      }
    }

    if (dishDto.hasSaladExtraOption) {
      saladExtras = await _saladExtras.getOrProduce(
        'saladExtras',
        (_) async => List.unmodifiable(
          await _pancserClient.getSaladExtras(),
        ),
      );
    }

    return (dishDto.toModel(), sideDishes, meatOptions, saladExtras);
  }

  Future<(List<Size>, List<Sauce>, List<Topping>)> getPizzaProperties() async {
    final properties = await _pizzaProperties.getOrProduce(
      'pizzaProperties',
      (_) => _pancserClient.getPizzaProperties(),
    );
    return (
      List<Size>.unmodifiable(properties.sizes),
      List<Sauce>.unmodifiable(properties.sauces),
      List<Topping>.unmodifiable(properties.toppings),
    );
  }
}
