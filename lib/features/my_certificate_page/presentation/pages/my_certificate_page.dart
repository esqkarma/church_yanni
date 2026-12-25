import 'package:church_user/core/language/l10n/generated/app_localizations.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../../../core/theme/app_sizes.dart';

class MyCertificatesPage extends StatelessWidget {
  const MyCertificatesPage({super.key});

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
              _buildHeader(context),
              SizedBox(height: AppSizes.marginMD),
              _buildCertificateList(context),
              SizedBox(height: AppSizes.marginLG),
              _buildOpenPdfButton(context),
              SizedBox(height: AppSizes.marginMD),
            ],
          ),
        ),
      ),
    );
  }

  // Header
  Widget _buildHeader(BuildContext context) {
    return Text(
      AppLocalizations.of(context)!.myCertificates,
      style: AppFonts.heading3,
    );
  }

  // Certificate List
  Widget _buildCertificateList(BuildContext context) {
    return Column(
      children: [
        _buildCertificateTile(
          title: AppLocalizations.of(context)!.baptismCertificate,
          subtitle: AppLocalizations.of(context)!.approvedPdfReady,
          status: AppLocalizations.of(context)!.download,
        ),
        SizedBox(height: AppSizes.marginSM),
        _buildCertificateTile(
          title: AppLocalizations.of(context)!.parishMembershipNoc,
          subtitle: AppLocalizations.of(context)!.pendingVerification2,
          status: AppLocalizations.of(context)!.pending,
        ),
        SizedBox(height: AppSizes.marginSM),
        _buildCertificateTile(
          title: AppLocalizations.of(context)!.confirmationCertificate,
          subtitle: AppLocalizations.of(context)!.approvedPdfReady,
          status: AppLocalizations.of(context)!.download,
        ),
      ],
    );
  }

  // Individual Certificate Tile
  Widget _buildCertificateTile({
    required String title,
    required String subtitle,
    required String status,
  }) {
    return InkWell(
      onTap: () {
        // TODO: Select or download certificate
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

  // Open Selected PDF Button
  Widget _buildOpenPdfButton(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(
        minWidth: double.infinity,
        minHeight: AppSizes.buttonHeight,
      ),
      child: ElevatedButton(
        onPressed: () {
          // TODO: Open selected PDF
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
          AppLocalizations.of(context)!.openSelectedPdf,
          style: AppFonts.button,
        ),
      ),
    );
  }
}