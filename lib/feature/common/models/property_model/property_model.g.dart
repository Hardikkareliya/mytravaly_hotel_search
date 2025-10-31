// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'property_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PropertyModel _$PropertyModelFromJson(
  Map<String, dynamic> json,
) => _PropertyModel(
  propertyName: json['propertyName'] as String? ?? '',
  propertyStar: (json['propertyStar'] as num?)?.toInt() ?? 0,
  propertyImage: const PropertyImageConverter().fromJson(json['propertyImage']),
  propertyCode: json['propertyCode'] as String? ?? '',
  propertyType: json['propertyType'] as String? ?? '',
  propertyUrl: json['propertyUrl'] as String? ?? '',
  propertyAddress: json['propertyAddress'] == null
      ? null
      : PropertyAddressModel.fromJson(
          json['propertyAddress'] as Map<String, dynamic>,
        ),
  staticPrice: json['staticPrice'] == null
      ? null
      : PriceModel.fromJson(json['staticPrice'] as Map<String, dynamic>),
  propertyMaxPrice: json['propertyMaxPrice'] == null
      ? null
      : PriceModel.fromJson(json['propertyMaxPrice'] as Map<String, dynamic>),
);

Map<String, dynamic> _$PropertyModelToJson(_PropertyModel instance) =>
    <String, dynamic>{
      'propertyName': instance.propertyName,
      'propertyStar': instance.propertyStar,
      'propertyImage': const PropertyImageConverter().toJson(
        instance.propertyImage,
      ),
      'propertyCode': instance.propertyCode,
      'propertyType': instance.propertyType,
      'propertyUrl': instance.propertyUrl,
      'propertyAddress': instance.propertyAddress,
      'staticPrice': instance.staticPrice,
      'propertyMaxPrice': instance.propertyMaxPrice,
    };

_PropertyAddressModel _$PropertyAddressModelFromJson(
  Map<String, dynamic> json,
) => _PropertyAddressModel(
  street: json['street'] as String? ?? '',
  city: json['city'] as String? ?? '',
  state: json['state'] as String? ?? '',
  country: json['country'] as String? ?? '',
  zipcode: json['zipcode'] as String? ?? '',
);

Map<String, dynamic> _$PropertyAddressModelToJson(
  _PropertyAddressModel instance,
) => <String, dynamic>{
  'street': instance.street,
  'city': instance.city,
  'state': instance.state,
  'country': instance.country,
  'zipcode': instance.zipcode,
};

_PriceModel _$PriceModelFromJson(Map<String, dynamic> json) => _PriceModel(
  amount: (json['amount'] as num?)?.toInt() ?? 0,
  displayAmount: json['displayAmount'] as String? ?? '',
  currencyAmount: json['currencyAmount'] as String? ?? '',
  currencySymbol: json['currencySymbol'] as String? ?? '',
);

Map<String, dynamic> _$PriceModelToJson(_PriceModel instance) =>
    <String, dynamic>{
      'amount': instance.amount,
      'displayAmount': instance.displayAmount,
      'currencyAmount': instance.currencyAmount,
      'currencySymbol': instance.currencySymbol,
    };

_PropertyImageModel _$PropertyImageModelFromJson(Map<String, dynamic> json) =>
    _PropertyImageModel(
      fullUrl: json['fullUrl'] as String? ?? '',
      location: json['location'] as String? ?? '',
      imageName: json['imageName'] as String? ?? '',
    );

Map<String, dynamic> _$PropertyImageModelToJson(_PropertyImageModel instance) =>
    <String, dynamic>{
      'fullUrl': instance.fullUrl,
      'location': instance.location,
      'imageName': instance.imageName,
    };
