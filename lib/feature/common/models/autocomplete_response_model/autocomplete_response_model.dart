import 'package:freezed_annotation/freezed_annotation.dart';

part 'autocomplete_response_model.freezed.dart';
part 'autocomplete_response_model.g.dart';

@freezed
abstract class AutoCompleteResponse with _$AutoCompleteResponse {
  const factory AutoCompleteResponse({
    required bool present,
    required int totalNumberOfResult,
    required AutoCompleteList autoCompleteList,
  }) = _AutoCompleteResponse;

  factory AutoCompleteResponse.fromJson(Map<String, dynamic> json) =>
      _$AutoCompleteResponseFromJson(json);
}

@freezed
abstract class AutoCompleteList with _$AutoCompleteList {
  const factory AutoCompleteList({
    AutoCompleteCategory? byPropertyName,
    AutoCompleteCategory? byStreet,
    AutoCompleteCategory? byCity,
    AutoCompleteCategory? byState,
    AutoCompleteCategory? byCountry,
  }) = _AutoCompleteList;

  factory AutoCompleteList.fromJson(Map<String, dynamic> json) =>
      _$AutoCompleteListFromJson(json);

  const AutoCompleteList._();

  List<AutoCompleteItem> get allResults => [
    ...?byPropertyName?.listOfResult,
    ...?byStreet?.listOfResult,
    ...?byCity?.listOfResult,
    ...?byState?.listOfResult,
    ...?byCountry?.listOfResult,
  ];
}

@freezed
abstract class AutoCompleteCategory with _$AutoCompleteCategory {
  const factory AutoCompleteCategory({
    required bool present,
    required List<AutoCompleteItem> listOfResult,
    required int numberOfResult,
  }) = _AutoCompleteCategory;

  factory AutoCompleteCategory.fromJson(Map<String, dynamic> json) =>
      _$AutoCompleteCategoryFromJson(json);
}

@freezed
abstract class AutoCompleteItem with _$AutoCompleteItem {
  const factory AutoCompleteItem({
    String? valueToDisplay,
    String? propertyName,
    Address? address,
    SearchArray? searchArray,
  }) = _AutoCompleteItem;

  factory AutoCompleteItem.fromJson(Map<String, dynamic> json) =>
      _$AutoCompleteItemFromJson(json);
}

@freezed
abstract class Address with _$Address {
  const factory Address({
    String? street,
    String? city,
    String? state,
    String? country,
  }) = _Address;

  factory Address.fromJson(Map<String, dynamic> json) =>
      _$AddressFromJson(json);
}

@freezed
abstract class SearchArray with _$SearchArray {
  const factory SearchArray({
    required String type,
    required List<String> query,
  }) = _SearchArray;

  factory SearchArray.fromJson(Map<String, dynamic> json) =>
      _$SearchArrayFromJson(json);
}
