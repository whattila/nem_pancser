import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nem_pancser/features/authentication/registration/models/address.dto.dart';
import '../../../../shared/utilities/functions.dart';
import 'delivery_mode.enum.dart';
import 'payment_mode.enum.dart';

part 'order.freezed.dart';
part 'order.g.dart';

@freezed
abstract class Order with _$Order {
  @JsonSerializable(
      explicitToJson: true,
      includeIfNull: false
  )
  const factory Order({
    required String name,
    required AddressDto address,
    required String phoneNumber,
    required String email,
    required PaymentMode paymentMode,
    required DeliveryMode deliveryMode,
    @JsonKey(toJson: optionalFieldToJson)
    String? comment,
  }) = _Order;

  factory Order.fromJson(Map<String, dynamic> json) => _$OrderFromJson(json);
}
