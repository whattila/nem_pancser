import 'package:dio/dio.dart';
import 'package:nem_pancser/features/buy/category/model/dish_category.dart';
import 'package:nem_pancser/features/buy/create_pizza/dto/pizza_properties.dto.dart';
import 'package:nem_pancser/features/buy/dish_details/dto/dish_options/dish_options.dto.dart';
import 'package:nem_pancser/features/buy/dish_list/model/dish_header.dart';
import 'package:retrofit/retrofit.dart';

import '../../../features/authentication/login/models/login.dto.dart';
import '../../../features/authentication/registration/models/registration.dto.dart';
import '../../../features/buy/dish_details/dto/dish/dish.dto.dart';
import '../../../features/buy/dish_details/model/dish_accessory/dish_accessory.dart';
import '../user_access_data_storage/models/user_access_data.model.dart';

part 'pancser_client.g.dart';

@RestApi(baseUrl: 'http://127.0.0.1:3000')
abstract class PancserClient {
  factory PancserClient(Dio dio, {String? baseUrl}) = _PancserClient;

  @POST('/auth/login')
  Future<UserAccessData> login({@Body() required LoginDto loginDto});

  @POST('/auth/register')
  Future<UserAccessData> register({@Body() required RegistrationDto registrationDto});

  @GET('/dishes/categories')
  Future<List<DishCategory>> getDishCategories();

  @GET('/dishes/categories/{id}/dishes')
  Future<List<DishHeader>> getDishesByCategory({@Path() required String id});

  @GET('/dishes/{id}')
  Future<DishDto> getDish({@Path() required String id});

  @GET('/dishes/dishOptions')
  Future<DishOptionsDto> getDishOptions();

  @GET('/dishes/saladExtras')
  Future<List<SaladExtra>> getSaladExtras();

  @GET('/dishes/pizzaProperties')
  Future<PizzaPropertiesDto> getPizzaProperties();
}