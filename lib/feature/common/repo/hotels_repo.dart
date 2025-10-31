import 'package:dev_essentials/dev_essentials.dart';
import 'package:mytravaly_hotel_search/core/utils/app_config.dart';
import 'package:mytravaly_hotel_search/core/utils/env_config.dart';
import 'package:mytravaly_hotel_search/feature/common/cubit/auth_cubit.dart';
import '../models/autocomplete_response_model/autocomplete_response_model.dart';
import '../models/property_model/property_model.dart';

class HotelsRepo {
  final AuthCubit? _authCubit;
  DevEssentialNetworkClient? _cachedClient;

  HotelsRepo({AuthCubit? authCubit}) : _authCubit = authCubit;

  DevEssentialNetworkClient get _client {
    final currentToken = _authCubit?.state.visitorToken;

    _cachedClient = DevEssentialNetworkClient(
      baseUrl: EnvConfig.baseUrl,
      globalHeaders: {
        'authtoken': EnvConfig.authToken,
        'visitortoken': currentToken,
      },
    );
    return _cachedClient!;
  }

  Future<List<PropertyModel>> getPropertyList({
    String? country,
    String? state,
    String? city,
    int? limit,
  }) async {
    if (country == null || country.isEmpty) {
      throw ArgumentError('Country is required');
    }

    final Map<String, dynamic> queryParams = {
      "action": "popularStay",
      "popularStay": {
        "limit": limit ?? AppConfig.defaultSearchLimit,
        "entityType": "Any",
        "filter": {
          "searchType": "byCity",
          "searchTypeInfo": {
            "country": country,
            "state": state ?? AppConfig.defaultState,
            "city": city ?? AppConfig.defaultCity,
          },
        },
        "currency": AppConfig.defaultCurrency,
      },
    };

    final response = await _client.post(url: '', data: queryParams);

    if (response.isSuccess) {
      List<PropertyModel> propertyList = List.empty(growable: true);
      if (response.data != null && response.data is Map<String, dynamic>) {
        final data = response.data as Map<String, dynamic>;
        if (data['status'] == false) {
          throw Exception(
            data['message'] as String? ??
                response.error ??
                'Something Went Wrong',
          );
        } else if (data['data'] != null && data['data'] is List) {
          propertyList = (data['data'] as List)
              .map(
                (jsonItem) =>
                    PropertyModel.fromJson(jsonItem as Map<String, dynamic>),
              )
              .toList();
        }
      }
      return propertyList;
    } else {
      throw Exception(response.error ?? 'Something Went Wrong');
    }
  }

  Future<List<AutoCompleteItem>> getSearchList(String query) async {
    if (query.isEmpty) {
      return [];
    }

    final Map<String, dynamic> queryParams = {
      "action": "searchAutoComplete",
      "searchAutoComplete": {
        "inputText": query.trim(),
        "searchType": [
          "byCity",
          "byState",
          "byCountry",
          "byRandom",
          "byPropertyName",
        ],
        "limit": AppConfig.defaultSearchLimit,
      },
    };

    try {
      final response = await _client.post(url: '', data: queryParams);
      List<AutoCompleteItem> autoCompleteList = List.empty(growable: true);

      if (response.data != null &&
          response.data is Map<String, dynamic> &&
          (response.data as Map<String, dynamic>).containsKey('data')) {
        final data = response.data as Map<String, dynamic>;
        final autoComplete = AutoCompleteResponse.fromJson(data['data']);
        autoCompleteList = autoComplete.autoCompleteList.allResults;
        return autoCompleteList;
      }
      return [];
    } catch (e) {
      throw Exception('Failed to fetch search results: $e');
    }
  }

  Future<List<PropertyModel>> getSearchPropertyList({
    required Map<String, dynamic> filterData,
  }) async {
    if (filterData.isEmpty) {
      throw ArgumentError('Filter data cannot be empty');
    }

    final Map<String, dynamic> queryParams = {
      "action": "getSearchResultListOfHotels",
      ...filterData,
    };

    try {
      final response = await _client.post(url: '', data: queryParams);
      List<PropertyModel> searchedPropertyResult = List.empty(growable: true);

      if (response.data != null && response.data is Map<String, dynamic>) {
        final data = response.data as Map<String, dynamic>;
        if (data.containsKey('data') &&
            data['data'] is Map<String, dynamic> &&
            (data['data'] as Map<String, dynamic>).containsKey(
              'arrayOfHotelList',
            )) {
          final hotelList =
              (data['data'] as Map<String, dynamic>)['arrayOfHotelList'];
          if (hotelList is List) {
            searchedPropertyResult = hotelList
                .map(
                  (jsonItem) =>
                      PropertyModel.fromJson(jsonItem as Map<String, dynamic>),
                )
                .toList();
          }
        }
      }
      return searchedPropertyResult;
    } catch (e) {
      throw Exception('Failed to fetch property search results: $e');
    }
  }
}
