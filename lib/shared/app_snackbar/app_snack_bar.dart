
import 'package:church_user/core/theme/app_colors.dart';
import 'package:church_user/core/theme/app_fonts.dart';
import 'package:church_user/core/theme/app_sizes.dart';
import 'package:material_ui/material_ui.dart';

class AppSnackBar {
  AppSnackBar._();

  static void success(BuildContext context, String message) {
    _show(
      context,
      message: message,
      backgroundColor: AppColors.success,
      icon: Icons.check_circle_outline,
    );
  }

  static void error(BuildContext context, String message) {
    _show(
      context,
      message: message,
      backgroundColor: AppColors.error,
      icon: Icons.error_outline,
    );
  }

  static void info(BuildContext context, String message) {
    _show(
      context,
      message: message,
      backgroundColor: AppColors.info,
      icon: Icons.info_outline,
    );
  }

  static void _show(
    BuildContext context, {
    required String message,
    required Color backgroundColor,
    required IconData icon,
  }) {
    final messenger = ScaffoldMessenger.of(context);

    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(
                icon,
                color: AppColors.white,
                size: AppSizes.iconSM,
              ),
              SizedBox(width: AppSizes.paddingSM),
              Expanded(
                child: Text(
                  message,
                  style: AppFonts.body.copyWith(
                    color: AppColors.white,
                    fontSize: AppSizes.fontSM,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          backgroundColor: backgroundColor,
          behavior: SnackBarBehavior.floating,
          margin: EdgeInsets.all(AppSizes.paddingMD),
          elevation: 2,
          duration: const Duration(seconds: 3),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              AppSizes.radiusMD,
            ),
          ),
        ),
      );
  }
}
