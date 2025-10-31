import 'package:dev_essentials/dev_essentials.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:mytravaly_hotel_search/core/utils/constants.dart';
import 'package:mytravaly_hotel_search/core/utils/string_ext.dart';
import '../../../core/custom_widgets/buttons/common_button.dart';
import '../../../core/theme/app_theme.dart';
import '../../../routes/app_router.dart';
import '../../common/models/autocomplete_response_model/autocomplete_response_model.dart';
import '../../common/services/property_search_service.dart';
import '../../common/widgets/custom_searchbar.dart';
import '../../common/widgets/property_card_item.dart';
import '../cubit/home_cubit.dart';
import '../models/ui_stats/home_state.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        HomeCubit homeCubit = BlocProvider.of<HomeCubit>(context);
        return SafeArea(
          child: Scaffold(
            appBar: AppBar(
              backgroundColor: AppColors.primary,
              title: Text(
                appName,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppColors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
              actions: [
                GestureDetector(
                  onTap: () => homeCubit.handleLogout(context),
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(100.0),
                      ),
                      child: const Padding(
                        padding: EdgeInsets.all(10.0),
                        child: Icon(
                          Icons.logout,
                          color: AppColors.primary,
                          size: 18,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            body: state.isLoading
                ? const Center(child: LoadingIndicator())
                : RefreshIndicator(
                  onRefresh: () async {
                    await homeCubit.onInit();
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10.0),
                    child: Column(
                      children: [
                        const SizedBox(height: 20),
                        CustomSearchBar(
                          searchService: ApiPropertySearchService(
                            hotelsRepo: homeCubit.hotelsRepo,
                          ),
                          onPropertySelected: (property) {
                            homeCubit.selectSearchProperty(
                              property: property,
                            );
                          },
                          onTapClear: () =>
                              homeCubit.clearSelectedProperty(),
                        ),
                        const SizedBox(height: 20),
                        CommonButton(
                          padding: const EdgeInsets.symmetric(vertical: 2),
                          text: 'Search',
                          onPressed: () async {
                            if (state.selectedSearchProperty == null) {
                              'Please select location'.showToast(
                                contentColor: AppColors.error,
                              );
                            }

                            context.push(
                              Routes.searchProperty,
                              extra: state.selectedSearchProperty,
                            );
                          },
                          color: AppColors.primary,
                          textColor: AppColors.white,
                        ),
                        const SizedBox(height: 20),
                        Expanded(
                          child: ListView.builder(
                            shrinkWrap: true,
                            itemCount: state.propertyList.length,
                            itemBuilder: (context, index) {
                              return PropertyCard(
                                propertyModel: state.propertyList[index],
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
          ),
        );
      },
    );
  }
}
