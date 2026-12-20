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
      backgroundColor: AppColors.background,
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
              _buildCertificateList(),
              SizedBox(height: AppSizes.marginLG),
              _buildOpenPdfButton(),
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
      'My certificates',
      style: AppFonts.heading3,
    );
  }

  // Certificate List
  Widget _buildCertificateList() {
    return Column(
      children: [
        _buildCertificateTile(
          title: 'Baptism Certificate',
          subtitle: 'Approved · PDF ready',
          status: 'Download',
        ),
        SizedBox(height: AppSizes.marginSM),
        _buildCertificateTile(
          title: 'Parish Membership / NOC',
          subtitle: 'Pending verification',
          status: 'Pending',
        ),
        SizedBox(height: AppSizes.marginSM),
        _buildCertificateTile(
          title: 'Confirmation Certificate',
          subtitle: 'Approved · PDF ready',
          status: 'Download',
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
            Container(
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
          ],
        ),
      ),
    );
  }

  // Open Selected PDF Button
  Widget _buildOpenPdfButton() {
    return SizedBox(
      width: double.infinity,
      height: AppSizes.buttonHeight,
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
          'Open selected PDF',
          style: AppFonts.button,
        ),
      ),
    );
  }
}