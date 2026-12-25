import 'package:church_user/shared/widgets/app_bar/app_bar.dart';
import 'package:church_user/core/language/l10n/generated/app_localizations.dart';
import 'package:church_user/core/theme/app_colors.dart';
import 'package:church_user/core/theme/app_fonts.dart';
import 'package:church_user/core/theme/app_sizes.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';



class RecentVisitsPage extends StatelessWidget {
  const RecentVisitsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppAppBar.inline(
              title: AppLocalizations.of(context)!.recentVisits2,
              subtitle: AppLocalizations.of(context)!.stMarySParishMemberServices,
              actionIcon: Icons.upload_outlined,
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
                    _buildHeader(context),
                    SizedBox(height: AppSizes.marginMD),
                    _buildVisitsList(context),
                    SizedBox(height: AppSizes.marginMD),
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
  Widget _buildHeader(BuildContext context) {
    return Text(
      AppLocalizations.of(context)!.recentVisits,
      style: AppFonts.heading3,
    );
  }

  // Visits List
  Widget _buildVisitsList(BuildContext context) {
    return Column(
      children: [
        _buildVisitTile(
          houseName: 'Thomas Villa',
          subtitle: AppLocalizations.of(context)!.visited02Dec2026,
          status: AppLocalizations.of(context)!.logged,
        ),
        SizedBox(height: AppSizes.marginSM),
        _buildVisitTile(
          houseName: 'Karma House',
          subtitle: AppLocalizations.of(context)!.visited28Nov2026,
          status: AppLocalizations.of(context)!.logged,
        ),
        SizedBox(height: AppSizes.marginSM),
        _buildVisitTile(
          houseName: 'Rose House',
          subtitle: AppLocalizations.of(context)!.visited21Nov2026,
          status: AppLocalizations.of(context)!.logged,
        ),
      ],
    );
  }

  // Individual Visit Tile
  Widget _buildVisitTile({
    required String houseName,
    required String subtitle,
    required String status,
  }) {
    return InkWell(
      onTap: () {
        // TODO: View visit details
      },
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(AppSizes.paddingMD),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(AppSizes.radiusMD),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            Expanded(
                flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    houseName,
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
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(AppSizes.radiusXL),
                ),
                child: Text(
                  status,
                  style: AppFonts.caption.copyWith(
                    color: AppColors.primary,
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