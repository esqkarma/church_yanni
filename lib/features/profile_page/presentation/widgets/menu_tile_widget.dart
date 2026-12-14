

import 'package:church_user/core/theme/app_colors.dart';
import 'package:church_user/core/theme/app_fonts.dart';
import 'package:church_user/core/theme/app_sizes.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class MenuTileWidget extends StatelessWidget {
  final  VoidCallback onTap;
  final  String title;
  final  String subtitle;
  final  IconData icon;
  const new({super.key, required this.onTap, required this.title, required this.subtitle, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: AppSizes.marginSM,
      ),
      child: Material(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(
          AppSizes.radiusMD,
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(
            AppSizes.radiusMD,
          ),
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(
              horizontal: AppSizes.paddingMD,
              vertical: AppSizes.paddingMD,
            ),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(10.w),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(
                      AppSizes.radiusSM,
                    ),
                  ),
                  child: Icon(
                    icon,
                    color: AppColors.primary,
                    size: AppSizes.iconMD,
                  ),
                ),

                SizedBox(width: AppSizes.marginMD),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: AppFonts.title,
                      ),

                      SizedBox(height: 3.h),

                      Text(
                        subtitle,
                        style: AppFonts.caption,
                      ),
                    ],
                  ),
                ),

                Icon(
                  Icons.chevron_right_rounded,
                  color: AppColors.textLight,
                  size: AppSizes.iconLG,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  
  }
}

