import 'package:freezed_annotation/freezed_annotation.dart';

part 'property_model.freezed.dart';

part 'property_model.g.dart';

@freezed
abstract class PropertyModel with _$PropertyModel {
  const factory PropertyModel({
    @Default('') String propertyName,
    @Default(0) int propertyStar,
    @PropertyImageConverter() PropertyImageModel? propertyImage,
    @Default('') String propertyCode,
    @Default('') String propertyType,
    @Default('') String propertyUrl,
    PropertyAddressModel? propertyAddress,
    PriceModel? staticPrice,
    PriceModel? propertyMaxPrice,
  }) = _PropertyModel;

  factory PropertyModel.fromJson(Map<String, dynamic> json) =>
      _$PropertyModelFromJson(json);
}

@freezed
abstract class PropertyAddressModel with _$PropertyAddressModel {
  const factory PropertyAddressModel({
    @Default('') String street,
    @Default('') String city,
    @Default('') String state,
    @Default('') String country,
    @Default('') String zipcode,
  }) = _PropertyAddressModel;

  factory PropertyAddressModel.fromJson(Map<String, dynamic> json) =>
      _$PropertyAddressModelFromJson(json);
}
@freezed
abstract class PriceModel with _$PriceModel {
  const factory PriceModel({
    @Default(0) int amount,
    @Default('') String displayAmount,
    @Default('') String currencyAmount,
    @Default('') String currencySymbol,
  }) = _PriceModel;

  factory PriceModel.fromJson(Map<String, dynamic> json) =>
      _$PriceModelFromJson(json);
}


@freezed
abstract class PropertyImageModel with _$PropertyImageModel {
  const factory PropertyImageModel({
    @Default('') String fullUrl,
    @Default('') String location,
    @Default('') String imageName,
  }) = _PropertyImageModel;

  factory PropertyImageModel.fromJson(Map<String, dynamic> json) =>
      _$PropertyImageModelFromJson(json);
}


class PropertyImageConverter
    implements JsonConverter<PropertyImageModel?, dynamic> {
  const PropertyImageConverter();

  @override
  PropertyImageModel? fromJson(dynamic json) {
    if (json == null) return null;

    // Case 1: plain string (URL)
    if (json is String) {
      return PropertyImageModel(fullUrl: json);
    }

    // Case 2: proper JSON object
    if (json is Map<String, dynamic>) {
      return PropertyImageModel.fromJson(json);
    }

    return null;
  }

  @override
  dynamic toJson(PropertyImageModel? object) => object?.toJson();
}
