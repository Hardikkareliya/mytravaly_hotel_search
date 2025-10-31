import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../common/models/autocomplete_response_model/autocomplete_response_model.dart';
import '../../../common/models/property_model/property_model.dart';

part 'property_search_state.freezed.dart';

@freezed
abstract class PropertySearchState with _$PropertySearchState {
  const factory PropertySearchState({
    @Default(false) bool isLoading,
    @Default([]) List<PropertyModel> searchPropertyResultList,
    @Default([]) List<String> preOrderList,
    AutoCompleteItem? selectedSearchProperty
  }) = _PropertySearchState;
}

extension PropertySearchStateExtension on PropertySearchState {
  PropertySearchState get toggleIsLoading => copyWith(isLoading: !isLoading);
}
