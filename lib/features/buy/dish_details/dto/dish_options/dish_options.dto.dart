import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nem_pancser/features/buy/dish_details/model/dish_accessory/dish_accessory.dart';

part 'dish_options.dto.freezed.dart';
part 'dish_options.dto.g.dart';

@freezed
abstract class DishOptionsDto with _$DishOptionsDto {
  const factory DishOptionsDto({
    required List<SideDish> sideDishes,
    required List<MeatOption> meatOptions,
  }) = _DishOptionsDto;

  factory DishOptionsDto.fromJson(Map<String, Object?> json) => _$DishOptionsDtoFromJson(json);
}