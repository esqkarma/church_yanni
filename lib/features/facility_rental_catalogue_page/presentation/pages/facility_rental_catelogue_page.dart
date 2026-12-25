import 'package:church_user/shared/widgets/app_bar/app_bar.dart';
import 'package:church_user/shared/widgets/responsive_card_grid.dart';
import 'package:church_user/core/language/l10n/generated/app_localizations.dart';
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
      body: SafeArea(
        child: Column(
          children: [
            AppAppBar.inline(
              title: AppLocalizations.of(context)!.facilityRental,
              subtitle: AppLocalizations.of(context)!.stMarySParishMemberServices,
              actionIcon: Icons.history,
              onAction: () => context.push(AppRoutesConstants.bookingDetailsPage),
              actionTooltip: AppLocalizations.of(context)!.bookingDetails,
            ),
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

  // Header
  Widget _buildHeader() {
    return Text(
      AppLocalizations.of(context)!.hallsRentalItems,
      style: AppFonts.heading3,
    );
  }

  // Search Field
  Widget _buildSearchField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context)!.searchFacilities,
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
              hintText: AppLocalizations.of(context)!.searchHallOrItem,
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
    return ResponsiveCardGrid(
      children: [
        _buildFacilityCard(
          title: AppLocalizations.of(context)!.parishAuditorium,
          subtitle: AppLocalizations.of(context)!.capacity400HourlyDailyTariff,
        ),
        _buildFacilityCard(
          title: AppLocalizations.of(context)!.miniHall,
          subtitle: AppLocalizations.of(context)!.capacity100HourlyDailyTariff,
        ),
        _buildFacilityCard(
          title: AppLocalizations.of(context)!.parishAuditorium,
          subtitle: AppLocalizations.of(context)!.capacity400HourlyDailyTariff,
        ),
        _buildFacilityCard(
          title: AppLocalizations.of(context)!.miniHall,
          subtitle: AppLocalizations.of(context)!.capacity100HourlyDailyTariff,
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
          AspectRatio(
            aspectRatio: 16 / 9,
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
          ),
          SizedBox(height: AppSizes.marginXS),

          // Subtitle
          Text(
            subtitle,
            style: AppFonts.caption,
          ),
          SizedBox(height: AppSizes.marginSM),

          // Book Button
          ConstrainedBox(
            constraints: BoxConstraints(
              minWidth: double.infinity,
              minHeight: AppSizes.buttonHeight * 0.7,
            ),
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
                AppLocalizations.of(context)!.book,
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