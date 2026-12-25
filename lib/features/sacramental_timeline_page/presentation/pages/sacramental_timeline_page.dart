import 'package:church_user/shared/widgets/app_bar/app_bar.dart';
import 'package:church_user/core/language/l10n/generated/app_localizations.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../../../core/theme/app_sizes.dart';

class SacramentalRecordsPage extends StatelessWidget {
  const SacramentalRecordsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: const AppAppBar(title: ''),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: AppSizes.paddingMD,
            vertical: AppSizes.paddingSM,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context),
              SizedBox(height: AppSizes.marginLG),
              _buildRecordTile(context,
                title: AppLocalizations.of(context)!.baptism,
                date: AppLocalizations.of(context)!.label12Mar2002,
                parish: AppLocalizations.of(context)!.stMarySParish,
                register: AppLocalizations.of(context)!.register102,
                isVerified: true,
              ),
              const Divider(),
              _buildRecordTile(context,
                title: AppLocalizations.of(context)!.firstHolyCommunion,
                date: AppLocalizations.of(context)!.label18Apr2010,
                parish: AppLocalizations.of(context)!.stMarySParish,
                register: AppLocalizations.of(context)!.register48,
                isVerified: true,
              ),
              const Divider(),
              _buildRecordTile(context,
                title: AppLocalizations.of(context)!.confirmation,
                date: AppLocalizations.of(context)!.label22Nov2015,
                parish: AppLocalizations.of(context)!.stMarySParish,
                register: AppLocalizations.of(context)!.register77,
                isVerified: true,
              ),
              const Divider(),
              _buildRecordTile(context,
                title: AppLocalizations.of(context)!.marriage,
                subtitle: AppLocalizations.of(context)!.notAvailableNoRecordLinked,
                isVerified: false,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Header
  Widget _buildHeader(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context)!.sacramentalRecords2,
          style: AppFonts.heading2,
        ),
        SizedBox(height: AppSizes.marginSM),
        Text(
          AppLocalizations.of(context)!.verifiedRecordsAreReadOnlyInTheMobileApp,
          style: AppFonts.bodySecondary,
        ),
      ],
    );
  }

  // Reusable Tile
  Widget _buildRecordTile(BuildContext context, {
    required String title,
    String? date,
    String? parish,
    String? register,
    String? subtitle,
    required bool isVerified,
  }) {
    return InkWell(
      onTap: () {
        // TODO: Handle tap if needed (e.g., view details)
      },
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: AppSizes.paddingMD),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Icon Container
            Container(
              padding: EdgeInsets.all(AppSizes.paddingSM),
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(AppSizes.radiusMD),
              ),
              child: Icon(
                Icons.star_rounded,
                color: AppColors.primaryDark,
                size: AppSizes.iconMD,
              ),
            ),
            
            SizedBox(width: AppSizes.marginMD),

            // Text Details
            Expanded(
              flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppFonts.title.copyWith(
                      color: AppColors.textPrimary,
                    ),
                  ),
                  SizedBox(height: AppSizes.marginXS),
                  
                  if (isVerified && date != null && parish != null && register != null)
                    Text(
                      '$date · $parish · $register',
                      style: AppFonts.caption,
                    )
                  else if (subtitle != null)
                    Text(
                      subtitle,
                      style: AppFonts.caption.copyWith(
                        color: AppColors.textLight,
                      ),
                    ),
                ],
              ),
            ),
            
            SizedBox(width: AppSizes.marginSM),

            // Status Badge
            if (isVerified)
              Flexible(
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSizes.paddingMD,
                    vertical: AppSizes.paddingXS,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.background,
                    borderRadius: BorderRadius.circular(AppSizes.radiusXL),
                  ),
                  child: Text(
                    AppLocalizations.of(context)!.verified,
                    style: AppFonts.caption.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              )
            else
              Flexible(
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSizes.paddingMD,
                    vertical: AppSizes.paddingXS,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.background,
                    borderRadius: BorderRadius.circular(AppSizes.radiusXL),
                  ),
                  child: Text(
                    '—',
                    style: AppFonts.caption.copyWith(
                      color: AppColors.textLight,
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