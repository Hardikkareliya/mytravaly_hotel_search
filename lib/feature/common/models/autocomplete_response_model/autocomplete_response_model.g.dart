// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'autocomplete_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AutoCompleteResponse _$AutoCompleteResponseFromJson(
  Map<String, dynamic> json,
) => _AutoCompleteResponse(
  present: json['present'] as bool,
  totalNumberOfResult: (json['totalNumberOfResult'] as num).toInt(),
  autoCompleteList: AutoCompleteList.fromJson(
    json['autoCompleteList'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$AutoCompleteResponseToJson(
  _AutoCompleteResponse instance,
) => <String, dynamic>{
  'present': instance.present,
  'totalNumberOfResult': instance.totalNumberOfResult,
  'autoCompleteList': instance.autoCompleteList,
};

_AutoCompleteList _$AutoCompleteListFromJson(
  Map<String, dynamic> json,
) => _AutoCompleteList(
  byPropertyName: json['byPropertyName'] == null
      ? null
      : AutoCompleteCategory.fromJson(
          json['byPropertyName'] as Map<String, dynamic>,
        ),
  byStreet: json['byStreet'] == null
      ? null
      : AutoCompleteCategory.fromJson(json['byStreet'] as Map<String, dynamic>),
  byCity: json['byCity'] == null
      ? null
      : AutoCompleteCategory.fromJson(json['byCity'] as Map<String, dynamic>),
  byState: json['byState'] == null
      ? null
      : AutoCompleteCategory.fromJson(json['byState'] as Map<String, dynamic>),
  byCountry: json['byCountry'] == null
      ? null
      : AutoCompleteCategory.fromJson(
          json['byCountry'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$AutoCompleteListToJson(_AutoCompleteList instance) =>
    <String, dynamic>{
      'byPropertyName': instance.byPropertyName,
      'byStreet': instance.byStreet,
      'byCity': instance.byCity,
      'byState': instance.byState,
      'byCountry': instance.byCountry,
    };

_AutoCompleteCategory _$AutoCompleteCategoryFromJson(
  Map<String, dynamic> json,
) => _AutoCompleteCategory(
  present: json['present'] as bool,
  listOfResult: (json['listOfResult'] as List<dynamic>)
      .map((e) => AutoCompleteItem.fromJson(e as Map<String, dynamic>))
      .toList(),
  numberOfResult: (json['numberOfResult'] as num).toInt(),
);

Map<String, dynamic> _$AutoCompleteCategoryToJson(
  _AutoCompleteCategory instance,
) => <String, dynamic>{
  'present': instance.present,
  'listOfResult': instance.listOfResult,
  'numberOfResult': instance.numberOfResult,
};

_AutoCompleteItem _$AutoCompleteItemFromJson(Map<String, dynamic> json) =>
    _AutoCompleteItem(
      valueToDisplay: json['valueToDisplay'] as String?,
      propertyName: json['propertyName'] as String?,
      address: json['address'] == null
          ? null
          : Address.fromJson(json['address'] as Map<String, dynamic>),
      searchArray: json['searchArray'] == null
          ? null
          : SearchArray.fromJson(json['searchArray'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AutoCompleteItemToJson(_AutoCompleteItem instance) =>
    <String, dynamic>{
      'valueToDisplay': instance.valueToDisplay,
      'propertyName': instance.propertyName,
      'address': instance.address,
      'searchArray': instance.searchArray,
    };

_Address _$AddressFromJson(Map<String, dynamic> json) => _Address(
  street: json['street'] as String?,
  city: json['city'] as String?,
  state: json['state'] as String?,
  country: json['country'] as String?,
);

Map<String, dynamic> _$AddressToJson(_Address instance) => <String, dynamic>{
  'street': instance.street,
  'city': instance.city,
  'state': instance.state,
  'country': instance.country,
};

_SearchArray _$SearchArrayFromJson(Map<String, dynamic> json) => _SearchArray(
  type: json['type'] as String,
  query: (json['query'] as List<dynamic>).map((e) => e as String).toList(),
);

Map<String, dynamic> _$SearchArrayToJson(_SearchArray instance) =>
    <String, dynamic>{'type': instance.type, 'query': instance.query};
