import 'package:church_user/shared/widgets/app_bar/app_bar.dart';
import 'package:church_user/core/language/l10n/generated/app_localizations.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../../../core/theme/app_sizes.dart';

class SubmittedPastoralEnquiriesPage extends StatelessWidget {
  const SubmittedPastoralEnquiriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppAppBar.inline(
              title: AppLocalizations.of(context)!.allPastoralEnquiries,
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
                    _buildEnquiryList(context),
                    SizedBox(height: AppSizes.marginLG),
                    _buildOpenDetailsButton(context),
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
      AppLocalizations.of(context)!.submittedPastoralRequests,
      style: AppFonts.heading3,
    );
  }

  // Enquiry List
  Widget _buildEnquiryList(BuildContext context) {
    return Column(
      children: [
        _buildEnquiryTile(
          title: AppLocalizations.of(context)!.houseBlessing,
          subtitle: AppLocalizations.of(context)!.submitted02Dec2026,
          status: AppLocalizations.of(context)!.submitted,
        ),
        SizedBox(height: AppSizes.marginSM),
        _buildEnquiryTile(
          title: AppLocalizations.of(context)!.pastoralVisit,
          subtitle: AppLocalizations.of(context)!.confirmed05Dec2026,
          status: AppLocalizations.of(context)!.confirmed,
        ),
        SizedBox(height: AppSizes.marginSM),
        _buildEnquiryTile(
          title: AppLocalizations.of(context)!.confessionAppointment,
          subtitle: AppLocalizations.of(context)!.pendingVerification2,
          status: AppLocalizations.of(context)!.pending,
        ),
      ],
    );
  }

  // Individual Enquiry Tile
  Widget _buildEnquiryTile({
    required String title,
    required String subtitle,
    required String status,
  }) {
    return InkWell(
      onTap: () {
        // TODO: Select or view enquiry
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

  // Open Selected Button
  Widget _buildOpenDetailsButton(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(
        minWidth: double.infinity,
        minHeight: AppSizes.buttonHeight,
      ),
      child: ElevatedButton(
        onPressed: () {
          // TODO: Open selected enquiry details
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSizes.radiusMD),
          ),
        ),
        child: Text(
          AppLocalizations.of(context)!.openSelectedEnquiry,
          style: AppFonts.button,
        ),
      ),
    );
  }
}