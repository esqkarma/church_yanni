
import 'package:church_user/features/profile_page/presentation/widgets/menu_widget.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../../../core/theme/app_sizes.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  // Sample data - replace with backend response later.
  static const String sampleQrData = 'SM2024001';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: AppSizes.paddingMD,
            vertical: AppSizes.paddingSM,
          ),
          child: Column(
            children: [
              _buildProfileHeader(context),
              SizedBox(height: AppSizes.marginLG),
              MenuWidget(),
              SizedBox(height: AppSizes.marginMD),
              _buildLogoutButton(),
            ],
          ),
        ),
      ),
    );
  }

  // Profile Header
  Widget _buildProfileHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: AppSizes.paddingMD,
        vertical: AppSizes.paddingXL,
      ),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(
          AppSizes.radiusLG,
        ),
      ),
      child: Column(
        children: [
          // Profile Picture
          Stack(
            clipBehavior: Clip.none,
            children: [
              CircleAvatar(
                radius: 58.r,
                backgroundColor: AppColors.primaryLight,
                child: Icon(
                  Icons.person,
                  size: 65.sp,
                  color: AppColors.white,
                ),
              ),

              Positioned(
                right: -2.w,
                bottom: 0,
                child: GestureDetector(
                  onTap: () {
                    // TODO: Change profile picture
                  },
                  child: Container(
                    padding: EdgeInsets.all(9.w),
                    decoration: BoxDecoration(
                      color: AppColors.secondary,
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(
                        color: AppColors.white,
                        width: 2,
                      ),
                    ),
                    child: Icon(
                      Icons.camera_alt_outlined,
                      color: AppColors.white,
                      size: AppSizes.iconSM,
                    ),
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: AppSizes.marginLG),

          // User Details + QR Code
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(AppSizes.paddingMD),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(
                AppSizes.radiusMD,
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Maria Thomas',
                        style: AppFonts.heading3,
                      ),

                      SizedBox(height: 4.h),

                      Text(
                        'Member ID: SM2024001',
                        style: AppFonts.caption,
                      ),

                      SizedBox(height: 4.h),

                      Text(
                        'St. Mary’s Parish',
                        style: AppFonts.bodySecondary,
                      ),
                    ],
                  ),
                ),

                SizedBox(width: AppSizes.marginSM),

                // Small QR Code
                GestureDetector(
                  onTap: () => _showQrDialog(context),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: EdgeInsets.all(4.w),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: AppColors.border,
                          ),
                          borderRadius: BorderRadius.circular(
                            AppSizes.radiusSM,
                          ),
                        ),
                        child: QrImageView(
                          data: sampleQrData,
                          size: 65.w,
                          padding: EdgeInsets.zero,
                          backgroundColor: AppColors.white,
                        ),
                      ),

                      SizedBox(height: 4.h),

                      Text(
                        'View QR',
                        style: AppFonts.caption.copyWith(
                          color: AppColors.primary,
                          fontSize: AppSizes.fontXS,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Enlarged QR Dialog

void _showQrDialog(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: true,
    builder: (dialogContext) {
      final screenHeight = MediaQuery.sizeOf(dialogContext).height;
      final qrSize = (screenHeight * 0.25).clamp(130.0, 220.0);

      return Dialog(
        backgroundColor: AppColors.white,
        insetPadding: EdgeInsets.symmetric(
          horizontal: AppSizes.paddingLG,
          vertical: AppSizes.paddingMD,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusLG),
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(AppSizes.paddingLG),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Membership QR',
                        style: AppFonts.heading3,
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(dialogContext),
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),

                SizedBox(height: AppSizes.marginSM),

                Text(
                  'Maria Thomas',
                  style: AppFonts.title,
                ),

                SizedBox(height: 4.h),

                Text(
                  'St. Mary’s Parish',
                  style: AppFonts.bodySecondary,
                ),

                SizedBox(height: AppSizes.marginMD),

                Container(
                  padding: EdgeInsets.all(AppSizes.paddingSM),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.border),
                    borderRadius: BorderRadius.circular(
                      AppSizes.radiusMD,
                    ),
                  ),
                  child: QrImageView(
                    data: sampleQrData,
                    size: qrSize,
                    padding: EdgeInsets.all(4.w),
                    backgroundColor: AppColors.white,
                  ),
                ),

                SizedBox(height: AppSizes.marginMD),

                Text(
                  'SM2024001',
                  style: AppFonts.title.copyWith(
                    color: AppColors.primary,
                  ),
                ),

                SizedBox(height: AppSizes.marginXS),

                Text(
                  'Show this QR code for membership verification',
                  textAlign: TextAlign.center,
                  style: AppFonts.caption,
                ),


            
              ],
            ),
          ),
        ),
      );
    },
  );
}

  // Profile Menu Items

  // Individual Menu Tile

  // Logout Button
  Widget _buildLogoutButton() {
    return SizedBox(
      width: double.infinity,
      child: TextButton.icon(
        onPressed: () {
          // TODO: Logout
        },
        icon: Icon(
          Icons.logout_rounded,
          color: AppColors.error,
          size: AppSizes.iconMD,
        ),
        label: Text(
          'Logout',
          style: AppFonts.title.copyWith(
            color: AppColors.error,
          ),
        ),
      ),
    );
  }
}
