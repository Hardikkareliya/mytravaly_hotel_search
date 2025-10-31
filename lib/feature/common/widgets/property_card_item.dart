import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../models/property_model/property_model.dart';

class PropertyCard extends StatelessWidget {
  const PropertyCard({super.key, required this.propertyModel});

  final PropertyModel propertyModel;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20.0),
        side: const BorderSide(color: AppColors.grey50, width: 1),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeroImage(context),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeaderSection(context),
                const SizedBox(height: 10.0),
                _buildStarRating(context),
                if (propertyModel.propertyAddress != null) ...[
                  const SizedBox(height: 12.0),
                  _buildAddressSection(context),
                ],
                const SizedBox(height: 14.0),
                _buildPriceSection(context),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroImage(BuildContext context) {
    return Stack(
      children: [
        SizedBox(
          width: double.infinity,
          height: 220.0,
          child:
              propertyModel.propertyImage != null &&
                  propertyModel.propertyImage!.fullUrl.isNotEmpty
              ? Image.network(
                  propertyModel.propertyImage!.fullUrl,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return _buildImagePlaceholder();
                  },
                  errorBuilder: (context, error, stackTrace) {
                    return _buildImagePlaceholder();
                  },
                )
              : _buildImagePlaceholder(),
        ),
        Positioned(
          top: 12.0,
          left: 12.0,
          child: _buildPropertyTypeBadge(context),
        ),
      ],
    );
  }

  Widget _buildImagePlaceholder() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.grey50, AppColors.grey50.withValues(alpha: 0.7)],
        ),
      ),
      child: const Center(
        child: Icon(Icons.hotel, size: 64.0, color: AppColors.grey),
      ),
    );
  }

  Widget _buildPropertyTypeBadge(BuildContext context) {
    if (propertyModel.propertyType.isEmpty) {
      return const SizedBox.shrink();
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 8.0),
      decoration: BoxDecoration(
        color: AppColors.secondary.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(24.0),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.15),
            blurRadius: 6.0,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Text(
        propertyModel.propertyType.toUpperCase(),
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: AppColors.white,
          fontWeight: FontWeight.w700,
          fontSize: 11.0,
          letterSpacing: 0.8,
        ),
      ),
    );
  }

  Widget _buildHeaderSection(BuildContext context) {
    return Text(
      propertyModel.propertyName.isNotEmpty
          ? propertyModel.propertyName
          : 'Unnamed Property',
      style: Theme.of(context).textTheme.titleLarge?.copyWith(
        fontWeight: FontWeight.w700,
        color: AppColors.almostBlack,
        fontSize: 18.0,
        height: 1.3,
      ),
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
    );
  }

  Widget _buildStarRating(BuildContext context) {
    if (propertyModel.propertyStar <= 0) {
      return const SizedBox.shrink();
    }

    return Row(
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(
            5,
            (index) => Icon(
              index < propertyModel.propertyStar
                  ? Icons.star_rounded
                  : Icons.star_border_rounded,
              color: AppColors.secondary,
              size: 18.0,
            ),
          ),
        ),
        const SizedBox(width: 6.0),
        Text(
          '${propertyModel.propertyStar}.0',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: AppColors.darkGrey,
            fontWeight: FontWeight.w600,
            fontSize: 14.0,
          ),
        ),
      ],
    );
  }

  Widget _buildAddressSection(BuildContext context) {
    final address = propertyModel.propertyAddress;
    if (address == null) {
      return const SizedBox.shrink();
    }

    final addressParts = <String>[];
    if (address.street.isNotEmpty) addressParts.add(address.street);
    if (address.city.isNotEmpty) addressParts.add(address.city);
    if (address.state.isNotEmpty) addressParts.add(address.state);
    if (address.country.isNotEmpty) addressParts.add(address.country);

    if (addressParts.isEmpty) {
      return const SizedBox.shrink();
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(Icons.location_on, size: 18.0, color: AppColors.primary),
        const SizedBox(width: 6.0),
        Expanded(
          child: Text(
            addressParts.join(', '),
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColors.darkGrey,
              fontSize: 13.0,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Widget _buildPriceSection(BuildContext context) {
    final priceModel =
        propertyModel.staticPrice ?? propertyModel.propertyMaxPrice;

    if (priceModel == null || priceModel.amount <= 0) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${priceModel.displayAmount.isNotEmpty ? priceModel.displayAmount : priceModel.currencyAmount}/-',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: AppColors.primary,
            fontSize: 22.0,
            fontWeight: FontWeight.w700,
            height: 1.0,
          ),
        ),
        const SizedBox(height: 2.0),
        Text(
          'per night',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: AppColors.grey,
            fontSize: 11.0,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
