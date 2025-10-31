import 'package:dev_essentials/dev_essentials.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mytravaly_hotel_search/core/utils/string_ext.dart';
import '../../../core/custom_widgets/buttons/common_button.dart';
import '../../../core/theme/app_theme.dart';
import '../../common/services/property_search_service.dart';
import '../../common/widgets/custom_searchbar.dart';
import '../../common/widgets/property_card_item.dart';
import '../cubit/property_search_cubit.dart';
import '../models/ui_stats/property_search_state.dart';

class PropertySearchView extends StatelessWidget {
  const PropertySearchView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PropertySearchCubit, PropertySearchState>(
      builder: (context, state) {
        PropertySearchCubit propertySearchCubit =
            BlocProvider.of<PropertySearchCubit>(context);
        return SafeArea(
          child: ScrollableScaffoldWrapper(
            appBar: AppBar(
              backgroundColor: AppColors.primary,
              title: Text(
                'Search Hotels',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppColors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            onRefresh: () async {
              if (state.selectedSearchProperty != null) {
                await propertySearchCubit.getSearchPropertyResults(
                  isSearch: true,
                );
              }
            },
            isLoading: state.isLoading,
            allowPagination: true,
            onPaginate: () async =>
                await propertySearchCubit.getSearchPropertyResults(),

            slivers: [
              SliverPadding(
                padding: const EdgeInsetsGeometry.symmetric(horizontal: 10.0),
                sliver: SliverAppBar(
                  toolbarHeight: 160,
                  backgroundColor: Colors.white,
                  elevation: 0,
                  leading: Column(
                    children: [
                      const SizedBox(height: 20),
                      CustomSearchBar(
                        text:
                            state.selectedSearchProperty?.valueToDisplay ??
                            'Search hotels...',
                        searchService: ApiPropertySearchService(
                          authCubit: propertySearchCubit.authCubit,
                        ),
                        onPropertySelected: (property) {
                          propertySearchCubit.selectSearchProperty(
                            property: property,
                          );
                        },
                        onTapClear: () =>
                            propertySearchCubit.clearSelectedProperty(),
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
                          await propertySearchCubit.getSearchPropertyResults(
                            isSearch: true,
                          );
                        },
                        color: AppColors.primary,
                        textColor: AppColors.white,
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                  pinned: true,
                  leadingWidth: double.maxFinite,
                ),
              ),
              state.searchPropertyResultList.isEmpty
                  ? SliverFillRemaining(
                      hasScrollBody: false,
                      child: Center(
                        child: Text(
                          'No items available'.tr,
                          textScaler: Dev.textScaler,
                          style: Theme.of(context).textTheme.labelLarge
                              ?.copyWith(color: AppColors.grey),
                        ),
                      ),
                    )
                  : SliverPadding(
                      padding: const EdgeInsetsGeometry.symmetric(
                        horizontal: 10.0,
                      ),
                      sliver: PaginableSliverList(
                        childCount: state.searchPropertyResultList.length,
                        errorIndicatorWidget:
                            (Exception exception, VoidCallback tryAgain) =>
                                const Text('data'),
                        progressIndicatorWidget: const SizedBox(
                          height: 100,
                          child: Center(child: LoadingIndicator()),
                        ),
                        itemBuilder: (BuildContext context, int index) {
                          return PropertyCard(
                            propertyModel:
                                state.searchPropertyResultList[index],
                          );
                        },
                      ),
                    ),
            ],
          ),
        );
      },
    );
  }
}
