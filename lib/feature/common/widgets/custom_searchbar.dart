import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';

import '../../../core/theme/app_theme.dart';
import '../models/autocomplete_response_model/autocomplete_response_model.dart';
import '../services/property_search_service.dart';

class CustomSearchBar extends StatefulWidget {
  const CustomSearchBar({
    super.key,
    this.onPropertySelected,
    required this.searchService,
    required this.onTapClear,
    this.placeholder,
    this.text,
  });

  final ValueChanged<AutoCompleteItem>? onPropertySelected;
  final PropertySearchService searchService;
  final String? placeholder;
  final VoidCallback onTapClear;
  final String? text;

  @override
  State<CustomSearchBar> createState() => _CustomSearchBarState();
}

class _CustomSearchBarState extends State<CustomSearchBar> {
  late final TextEditingController _textController;
  FocusNode? _currentFocusNode;

  @override
  void initState() {
    super.initState();
    _textController = TextEditingController();
    if(widget.text!=null){
      _textController.text=  widget.text!;
    }

  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TypeAheadField<AutoCompleteItem>(
      controller: _textController,
      debounceDuration: const Duration(milliseconds: 300),
      suggestionsCallback: (pattern) async {
        if (pattern.isEmpty) {
          return [];
        }
        return await widget.searchService.searchProperties(pattern);
      },
      itemBuilder: (context, property) =>
          _buildSuggestionItem(context, property),
      onSelected: (item) {
        _textController.text = item.valueToDisplay ?? '';
        _textController.selection = TextSelection.fromPosition(
          TextPosition(offset: _textController.text.length),
        );
        if (_currentFocusNode?.hasFocus ?? false) {
          _currentFocusNode?.unfocus();
        }
        widget.onPropertySelected?.call(item);
      },
      hideOnSelect: true,
      hideOnUnfocus: true,
      hideWithKeyboard: true,
      builder: (context, controller, focusNode) {
        _currentFocusNode = focusNode;
        return ValueListenableBuilder<TextEditingValue>(
          valueListenable: controller,
          builder: (context, value, _) {
            return TextField(
              controller: controller,
              focusNode: focusNode,
              decoration: InputDecoration(
                hintText: widget.placeholder ?? 'Search hotels...',
                hintStyle: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(color: AppColors.grey),
                prefixIcon: const Icon(Icons.search, color: AppColors.grey),
                suffixIcon: value.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear, color: AppColors.grey),
                        onPressed: () {
                          controller.clear();
                          widget.onTapClear.call();
                        },
                      )
                    : null,
                filled: true,
                fillColor: AppColors.white,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 16.0,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.0),
                  borderSide: const BorderSide(
                    color: AppColors.grey50,
                    width: 1.0,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.0),
                  borderSide: const BorderSide(
                    color: AppColors.grey50,
                    width: 1.0,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.0),
                  borderSide: const BorderSide(
                    color: AppColors.primary,
                    width: 2.0,
                  ),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.0),
                  borderSide: const BorderSide(
                    color: AppColors.error,
                    width: 1.0,
                  ),
                ),
              ),
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: AppColors.almostBlack),
            );
          },
        );
      },
      decorationBuilder: (context, child) {
        return Material(
          elevation: 4.0,
          borderRadius: BorderRadius.circular(12.0),
          shadowColor: AppColors.black.withValues(alpha: 0.1),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12.0),
            child: child,
          ),
        );
      },
      offset: const Offset(0, 8),
      constraints: const BoxConstraints(maxHeight: 400),
      hideOnLoading: false,
      hideOnEmpty: false,
      hideOnError: false,
      loadingBuilder: (context) => _buildLoadingWidget(context),
      errorBuilder: (context, error) => _buildErrorWidget(context, error),
      emptyBuilder: (context) => _buildEmptyWidget(context),
    );
  }

  Widget _buildSuggestionItem(BuildContext context, AutoCompleteItem item) {
    final addressParts = <String>[];
    if (item.address != null) {
      final address = item.address!;
      if (address.street != null && address.street!.isNotEmpty) {
        addressParts.add(address.street!);
      }
      if (address.city != null && address.city!.isNotEmpty) {
        addressParts.add(address.city!);
      }
      if (address.state != null && address.state!.isNotEmpty) {
        addressParts.add(address.state!);
      }
      if (address.country != null && address.country!.isNotEmpty) {
        addressParts.add(address.country!);
      }
    }

    final bottomLineText = addressParts.isNotEmpty
        ? addressParts.join(' • ')
        : item.valueToDisplay ?? '';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.grey50, width: 0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            item.valueToDisplay ?? '',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              fontWeight: FontWeight.w600,
              color: AppColors.almostBlack,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),

          if (bottomLineText.isNotEmpty) ...[
            const SizedBox(height: 2.0),
            Text(
              bottomLineText,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.normal,
                fontSize: 10,
                color: AppColors.darkGrey,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildLoadingWidget(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      child: const Center(
        child: SizedBox(
          width: 24.0,
          height: 24.0,
          child: CircularProgressIndicator(
            strokeWidth: 2.0,
            color: AppColors.primary,
          ),
        ),
      ),
    );
  }

  Widget _buildErrorWidget(BuildContext context, Object error) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          const Icon(Icons.error_outline, color: AppColors.error, size: 20.0),
          const SizedBox(width: 12.0),
          Expanded(
            child: Text(
              'Error loading suggestions',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: AppColors.error),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyWidget(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          const Icon(Icons.search_off, color: AppColors.grey, size: 20.0),
          const SizedBox(width: 12.0),
          Expanded(
            child: Text(
              'No hotels found',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: AppColors.grey),
            ),
          ),
        ],
      ),
    );
  }
}
