import 'package:church_user/core/language/l10n/generated/app_localizations.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../../../core/theme/app_sizes.dart';

class MyPrayerRequestsPage extends StatefulWidget {
  const MyPrayerRequestsPage({super.key});

  @override
  State<MyPrayerRequestsPage> createState() =>
      _MyPrayerRequestsPageState();
}

class _MyPrayerRequestsPageState extends State<MyPrayerRequestsPage> {
  int _selectedTabIndex = 0;

  List<String> get _tabs => [
    AppLocalizations.of(context)!.all,
    AppLocalizations.of(context)!.prayer,
    AppLocalizations.of(context)!.mass,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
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
              _buildTabs(),
              SizedBox(height: AppSizes.marginMD),
              _buildRequestList(),
              SizedBox(height: AppSizes.marginMD),
            ],
          ),
        ),
      ),
    );
  }

  // Header
  Widget _buildHeader() {
    return Text(
      AppLocalizations.of(context)!.mySubmittedRequests,
      style: AppFonts.heading3,
    );
  }

  // Tabs
  Widget _buildTabs() {
    return Container(
      padding: EdgeInsets.all(AppSizes.paddingXS),
      decoration: BoxDecoration(
        color: AppColors.divider,
        borderRadius: BorderRadius.circular(AppSizes.radiusMD),
      ),
      child: Row(
        children: List.generate(_tabs.length, (index) {
          final isSelected = _selectedTabIndex == index;

          return Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _selectedTabIndex = index;
                });
              },
              child: Container(
                padding: EdgeInsets.symmetric(
                  vertical: AppSizes.paddingSM,
                ),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.white
                      : AppColors.divider,
                  borderRadius: BorderRadius.circular(AppSizes.radiusSM),
                ),
                child: Center(
                  child: Text(
                    _tabs[index],
                    style: AppFonts.caption.copyWith(
                      color: isSelected
                          ? AppColors.primary
                          : AppColors.textSecondary,
                      fontWeight:
                          isSelected ? FontWeight.w600 : FontWeight.w400,
                    ),
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  // Request List
  Widget _buildRequestList() {
    return Column(
      children: [
        _buildRequestTile(
          title: AppLocalizations.of(context)!.prayerRequestFamilyHealth,
          subtitle: AppLocalizations.of(context)!.submitted,
          status: AppLocalizations.of(context)!.submitted,
        ),
        SizedBox(height: AppSizes.marginSM),
        _buildRequestTile(
          title: AppLocalizations.of(context)!.massIntentionThanksgiving,
          subtitle: AppLocalizations.of(context)!.scheduledForMass,
          status: AppLocalizations.of(context)!.scheduledForMass,
        ),
        SizedBox(height: AppSizes.marginSM),
        _buildRequestTile(
          title: AppLocalizations.of(context)!.prayerRequestDepartedSoul,
          subtitle: AppLocalizations.of(context)!.prayedFor,
          status: AppLocalizations.of(context)!.prayedFor,
        ),
      ],
    );
  }

  // Individual Request Tile
  Widget _buildRequestTile({
    required String title,
    required String subtitle,
    required String status,
  }) {
    final isSubmitted = status == AppLocalizations.of(context)!.submitted;

    return InkWell(
      onTap: () {
        // TODO: View request details
      },
      child: Container(
        padding: EdgeInsets.all(AppSizes.paddingMD),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(AppSizes.radiusMD),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
                flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppFonts.body.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: AppSizes.marginXS),
                  Text(
                    subtitle,
                    style: AppFonts.caption,
                  ),
                ],
              ),
            ),
            SizedBox(width: AppSizes.marginSM),
            Flexible(
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSizes.paddingSM,
                  vertical: AppSizes.paddingXS,
                ),
                decoration: BoxDecoration(
                  color: isSubmitted
                      ? AppColors.warning.withOpacity(0.1)
                      : AppColors.background,
                  borderRadius: BorderRadius.circular(AppSizes.radiusXL),
                ),
                child: Text(
                  status,
                  style: AppFonts.caption.copyWith(
                    color: isSubmitted
                        ? AppColors.warning
                        : AppColors.success,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}