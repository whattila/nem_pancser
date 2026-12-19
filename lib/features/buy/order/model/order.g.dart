// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Order _$OrderFromJson(Map<String, dynamic> json) => _Order(
  name: json['name'] as String,
  address: AddressDto.fromJson(json['address'] as Map<String, dynamic>),
  phoneNumber: json['phoneNumber'] as String,
  email: json['email'] as String,
  paymentMode: $enumDecode(_$PaymentModeEnumMap, json['paymentMode']),
  deliveryMode: $enumDecode(_$DeliveryModeEnumMap, json['deliveryMode']),
  comment: json['comment'] as String?,
);

Map<String, dynamic> _$OrderToJson(_Order instance) => <String, dynamic>{
  'name': instance.name,
  'address': instance.address.toJson(),
  'phoneNumber': instance.phoneNumber,
  'email': instance.email,
  'paymentMode': _$PaymentModeEnumMap[instance.paymentMode]!,
  'deliveryMode': _$DeliveryModeEnumMap[instance.deliveryMode]!,
  'comment': ?optionalFieldToJson(instance.comment),
};

const _$PaymentModeEnumMap = {
  PaymentMode.cash: 'cash',
  PaymentMode.bigCash: 'bigCash',
  PaymentMode.card: 'card',
  PaymentMode.otpSzep: 'otpSzep',
  PaymentMode.mbhSzep: 'mbhSzep',
  PaymentMode.knhSzep: 'knhSzep',
};

const _$DeliveryModeEnumMap = {
  DeliveryMode.homeDelivery: 'homeDelivery',
  DeliveryMode.takeOut: 'takeOut',
};
