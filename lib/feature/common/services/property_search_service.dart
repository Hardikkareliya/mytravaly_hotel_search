import '../../common/cubit/auth_cubit.dart';
import '../../common/models/autocomplete_response_model/autocomplete_response_model.dart';
import '../../common/repo/hotels_repo.dart';

abstract class PropertySearchService {
  Future<List<AutoCompleteItem>> searchProperties(String query);
}

class ApiPropertySearchService implements PropertySearchService {
  final HotelsRepo _hotelsRepo;

  ApiPropertySearchService({HotelsRepo? hotelsRepo, AuthCubit? authCubit})
    : _hotelsRepo = hotelsRepo ?? HotelsRepo(authCubit: authCubit);

  @override
  Future<List<AutoCompleteItem>> searchProperties(String query) async {
    List<AutoCompleteItem> allSuggestionsList = await _hotelsRepo
        .getSearchList(query);
    return allSuggestionsList;
  }
}
