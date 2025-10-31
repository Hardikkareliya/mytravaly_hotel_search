import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../common/models/autocomplete_response_model/autocomplete_response_model.dart';
import '../../../common/models/property_model/property_model.dart';

part 'home_state.freezed.dart';

@freezed
abstract class HomeState with _$HomeState {
  const factory HomeState({
    @Default(false) bool isLoading,
    @Default([]) List<PropertyModel> propertyList,
    AutoCompleteItem? selectedSearchProperty
  }) = _HomeState;
}

extension HomeStateExtension on HomeState {
  HomeState get toggleIsLoading => copyWith(isLoading: !isLoading);
}
