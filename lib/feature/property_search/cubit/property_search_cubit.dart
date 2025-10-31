import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mytravaly_hotel_search/core/utils/app_config.dart';
import 'package:mytravaly_hotel_search/core/utils/error_handler.dart';
import 'package:mytravaly_hotel_search/feature/common/cubit/auth_cubit.dart';
import 'package:mytravaly_hotel_search/feature/common/models/autocomplete_response_model/autocomplete_response_model.dart';

import '../../../routes/app_router.dart';
import '../../common/models/property_model/property_model.dart';
import '../../common/repo/hotels_repo.dart';
import '../models/ui_stats/property_search_state.dart';

class PropertySearchCubit extends Cubit<PropertySearchState> {
  PropertySearchCubit({AuthCubit? authCubit, HotelsRepo? hotelsRepo})
      : _authCubit = authCubit,
        _hotelsRepo = hotelsRepo ?? HotelsRepo(authCubit: authCubit),
        super(const PropertySearchState());

  final AuthCubit? _authCubit;
  final HotelsRepo _hotelsRepo;

  AuthCubit get authCubit {
    if (_authCubit != null) return _authCubit;
    final context = rootNavigatorKey.currentContext;
    return context!.read<AuthCubit>();
  }

  HotelsRepo get hotelsRepo => _hotelsRepo;

  Future<void> onInit(AutoCompleteItem selectedProperty) async {
    emit(state.copyWith(selectedSearchProperty: selectedProperty));
    if (authCubit.state.visitorToken != null) {
      await getSearchPropertyResults(isSearch: true);
    }
  }

  Future<void> getSearchPropertyResults({bool isSearch = false}) async {
    try {
      if (isSearch) {
        emit(state.toggleIsLoading);
      }
      List<String> preOrderList = isSearch ? [] : state.preOrderList;

      final now = DateTime.now();
      final checkIn = now.add(const Duration(days: 1));
      final checkOut = checkIn.add(const Duration(days: 2));

      Map<String, dynamic> filterData = {
        "getSearchResultListOfHotels": {
          "searchCriteria": {
            "checkIn": checkIn.toIso8601String().split('T')[0],
            "checkOut": checkOut.toIso8601String().split('T')[0],
            "rooms": 2,
            "adults": 2,
            "children": 0,
            "searchType": state.selectedSearchProperty?.searchArray?.type,
            "searchQuery": state.selectedSearchProperty?.searchArray?.query,
            "accommodation": ["all", "hotel"],
            "arrayOfExcludedSearchType": ["street"],
            "highPrice": "3000000",
            "lowPrice": "0",
            "limit": AppConfig.defaultPropertyLimit,
            "preloaderList": preOrderList,
            "currency": AppConfig.defaultCurrency,
            "rid": 0,
          },
        },
      };

      List<PropertyModel> searchPropertyApiResultList = 
          await _hotelsRepo.getSearchPropertyList(filterData: filterData);

      List<PropertyModel> searchPropertyResultList = isSearch
          ? List.empty(growable: true)
          : List.from(state.searchPropertyResultList);

      if (searchPropertyApiResultList.isNotEmpty) {
        searchPropertyResultList.addAll(searchPropertyApiResultList);

        emit(
          state.copyWith(
            searchPropertyResultList: searchPropertyResultList,
            preOrderList: !isSearch
                ? [
                    ...state.preOrderList,
                    ...searchPropertyApiResultList.map((e) => e.propertyCode),
                  ]
                : [],
          ),
        );
      }
    } catch (error) {
      ErrorHandler.showError(error.toString());
    } finally {
      if (state.isLoading) {
        emit(state.toggleIsLoading);
      }
    }
  }

  void selectSearchProperty({required AutoCompleteItem property}) {
    emit(state.copyWith(selectedSearchProperty: property));
  }

  void clearSelectedProperty() {
    emit(state.copyWith(selectedSearchProperty: null));
  }
}
