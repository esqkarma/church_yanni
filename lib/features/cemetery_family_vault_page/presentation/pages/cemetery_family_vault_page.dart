import 'package:church_user/shared/widgets/app_bar/app_bar.dart';
import 'package:church_user/core/language/l10n/generated/app_localizations.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../../../core/theme/app_sizes.dart';

class CemeteryFamilyVaultPage extends StatelessWidget {
  const CemeteryFamilyVaultPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppAppBar.inline(
              title: AppLocalizations.of(context)!.cemeteryFamilyVault,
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
                    _buildVaultSummaryCard(context),
                    SizedBox(height: AppSizes.marginMD),
                    _buildVaultDetails(context),
                    SizedBox(height: AppSizes.marginLG),
                    _buildBurialRecordsSection(context),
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
      AppLocalizations.of(context)!.familyCemeteryRecords,
      style: AppFonts.heading3,
    );
  }

  // Vault Summary Card
  Widget _buildVaultSummaryCard(BuildContext context) {
    return InkWell(
      onTap: () {
        // TODO: View vault details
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
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
                flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Karma Family Vault',
                    style: AppFonts.body.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: AppSizes.marginXS),
                  Text(
                    AppLocalizations.of(context)!.allocatedFamilyGraveVault,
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
                  AppLocalizations.of(context)!.active,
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

  // Vault Details
  Widget _buildVaultDetails(BuildContext context) {
    return Column(
      children: [
        _buildDetailRow(
          label: AppLocalizations.of(context)!.vaultNumber,
          value: AppLocalizations.of(context)!.blockB024,
        ),
        SizedBox(height: AppSizes.marginSM),
        const Divider(),
        SizedBox(height: AppSizes.marginSM),
        _buildDetailRow(
          label: AppLocalizations.of(context)!.blockLocation,
          value: AppLocalizations.of(context)!.northSection,
        ),
        SizedBox(height: AppSizes.marginSM),
        const Divider(),
        SizedBox(height: AppSizes.marginSM),
        _buildDetailRow(
          label: AppLocalizations.of(context)!.renewalMaintenance,
          value: AppLocalizations.of(context)!.upToDate,
        ),
      ],
    );
  }

  Widget _buildDetailRow({
    required String label,
    required String value,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            label,
            style: AppFonts.bodySecondary,
          ),
        ),
        SizedBox(width: AppSizes.marginSM),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: AppFonts.body.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  // Burial Records Section
  Widget _buildBurialRecordsSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context)!.burialRecords,
          style: AppFonts.title.copyWith(
            fontSize: AppSizes.fontMD,
          ),
        ),
        SizedBox(height: AppSizes.marginSM),
        _buildBurialRecordTile(context,
          subtitle: AppLocalizations.of(context)!.burialDate14May2018,
        ),
        SizedBox(height: AppSizes.marginSM),
        _buildBurialRecordTile(context,
          subtitle: AppLocalizations.of(context)!.burialDate03Jan2022,
        ),
      ],
    );
  }

  // Individual Burial Record Tile
  Widget _buildBurialRecordTile(BuildContext context, {
    required String subtitle,
  }) {
    return InkWell(
      onTap: () {
        // TODO: View burial record details
      },
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(AppSizes.paddingMD),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(AppSizes.radiusMD),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppLocalizations.of(context)!.familyMemberRecord,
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
    );
  }

}