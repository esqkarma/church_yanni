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
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        surfaceTintColor: AppColors.white,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new,
            color: AppColors.textPrimary,
            size: AppSizes.iconMD,
          ),
          onPressed: () {},
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: AppSizes.paddingMD,
            vertical: AppSizes.paddingSM,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              SizedBox(height: AppSizes.marginLG),
              _buildRecordTile(
                title: 'Baptism',
                date: '12 Mar 2002',
                parish: 'St. Mary’s Parish',
                register: 'Register 102',
                isVerified: true,
              ),
              _buildDivider(),
              _buildRecordTile(
                title: 'First Holy Communion',
                date: '18 Apr 2010',
                parish: 'St. Mary’s Parish',
                register: 'Register 48',
                isVerified: true,
              ),
              _buildDivider(),
              _buildRecordTile(
                title: 'Confirmation',
                date: '22 Nov 2015',
                parish: 'St. Mary’s Parish',
                register: 'Register 77',
                isVerified: true,
              ),
              _buildDivider(),
              _buildRecordTile(
                title: 'Marriage',
                subtitle: 'Not available · No record linked',
                isVerified: false,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Header
  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Sacramental records',
          style: AppFonts.heading2,
        ),
        SizedBox(height: AppSizes.marginSM),
        Text(
          'Verified records are read-only in the mobile app.',
          style: AppFonts.bodySecondary,
        ),
      ],
    );
  }

  // Reusable Tile
  Widget _buildRecordTile({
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
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSizes.paddingMD,
                  vertical: AppSizes.paddingXS,
                ),
                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(AppSizes.radiusXL),
                ),
                child: Text(
                  'Verified',
                  style: AppFonts.caption.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              )
            else
              Container(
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
          ],
        ),
      ),
    );
  }

  // Divider
  Widget _buildDivider() {
    return Divider(
      color: AppColors.divider,
      thickness: 1,
      height: 1,
    );
  }
}