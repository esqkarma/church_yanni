import 'package:church_user/core/app_routers/app_routes_constants.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../../../core/theme/app_sizes.dart';

class FacilityRentalCataloguePage extends StatefulWidget {
  const FacilityRentalCataloguePage({super.key});

  @override
  State<FacilityRentalCataloguePage> createState() =>
      _FacilityRentalCataloguePageState();
}

class _FacilityRentalCataloguePageState
    extends State<FacilityRentalCataloguePage> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSizes.paddingMD,
                  vertical: AppSizes.paddingMD,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeader(),
                    SizedBox(height: AppSizes.marginMD),
                    _buildSearchField(),
                    SizedBox(height: AppSizes.marginMD),
                    _buildCatalogGrid(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // App Bar
  Widget _buildAppBar() {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSizes.paddingMD,
        vertical: AppSizes.paddingSM,
      ),
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border(
          bottom: BorderSide(
            color: AppColors.divider,
          ),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Facility Rental Catalog',
                  style: AppFonts.title,
                ),
                SizedBox(height: AppSizes.marginXS),
                Text(
                  'St. Mary’s Parish · Member services',
                  style: AppFonts.caption,
                ),
              ],
            ),
          ),
          SizedBox(width: AppSizes.marginSM),
          GestureDetector(
            onTap: () {
              context.push(AppRoutesConstants.bookingDetailsPage);
            },
            child: Container(
              padding: EdgeInsets.all(AppSizes.paddingSM),
              decoration: BoxDecoration(
                color: AppColors.background,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.history,
                color: AppColors.textPrimary,
                size: AppSizes.iconMD,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Header
  Widget _buildHeader() {
    return Text(
      'Halls & rental items',
      style: AppFonts.heading3,
    );
  }

  // Search Field
  Widget _buildSearchField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Search facilities',
          style: AppFonts.body.copyWith(
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: AppSizes.marginSM),
        Container(
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(AppSizes.radiusMD),
            border: Border.all(color: AppColors.border),
          ),
          child: TextField(
            controller: _searchController,
            style: AppFonts.body,
            decoration: InputDecoration(
              hintText: 'Search hall or item',
              hintStyle: AppFonts.bodySecondary.copyWith(
                color: AppColors.textLight,
              ),
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(
                horizontal: AppSizes.paddingMD,
                vertical: AppSizes.paddingMD,
              ),
            ),
          ),
        ),
      ],
    );
  }

  // Catalog Grid
  Widget _buildCatalogGrid() {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: AppSizes.marginMD,
      crossAxisSpacing: AppSizes.marginMD,
      childAspectRatio: 0.72,
      children: [
        _buildFacilityCard(
          title: 'Parish Auditorium',
          subtitle: 'Capacity 400 · Hourly / daily tariff',
        ),
        _buildFacilityCard(
          title: 'Mini Hall',
          subtitle: 'Capacity 100 · Hourly / daily tariff',
        ),
        _buildFacilityCard(
          title: 'Parish Auditorium',
          subtitle: 'Capacity 400 · Hourly / daily tariff',
        ),
        _buildFacilityCard(
          title: 'Mini Hall',
          subtitle: 'Capacity 100 · Hourly / daily tariff',
        ),
      ],
    );
  }

  // Individual Facility Card
  Widget _buildFacilityCard({
    required String title,
    required String subtitle,
  }) {
    return Container(
      padding: EdgeInsets.all(AppSizes.paddingSM),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppSizes.radiusLG),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image Placeholder
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(AppSizes.radiusMD),
                border: Border.all(color: AppColors.border),
              ),
              child: Icon(
                Icons.home_outlined,
                color: AppColors.primary,
                size: AppSizes.iconLG,
              ),
            ),
          ),
          SizedBox(height: AppSizes.marginSM),

          // Title
          Text(
            title,
            style: AppFonts.body.copyWith(
              fontWeight: FontWeight.w600,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: AppSizes.marginXS),

          // Subtitle
          Text(
            subtitle,
            style: AppFonts.caption,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: AppSizes.marginSM),

          // Book Button
          SizedBox(
            width: double.infinity,
            height: AppSizes.buttonHeight * 0.7,
            child: ElevatedButton(
              onPressed: () {
                context.push(AppRoutesConstants.facilityBookingPage);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.background,
                foregroundColor: AppColors.primary,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppSizes.radiusSM),
                ),
              ),
              child: Text(
                'Book',
                style: AppFonts.button.copyWith(
                  color: AppColors.primary,
                  fontSize: AppSizes.fontMD,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}