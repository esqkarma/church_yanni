import 'package:church_user/core/theme/app_colors.dart';
import 'package:church_user/core/theme/app_fonts.dart';
import 'package:church_user/core/theme/app_sizes.dart';
import 'package:material_ui/material_ui.dart';

class MenuTileWidget extends StatelessWidget {
  const MenuTileWidget({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
    this.subtitle,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final subtitle = this.subtitle;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: AppSizes.paddingMD,
          vertical: AppSizes.paddingSM,
        ),
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: AppSizes.iconTileSize),
          child: Row(
            children: [
              Container(
                width: AppSizes.iconTileSize,
                height: AppSizes.iconTileSize,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(AppSizes.radiusSM),
                ),
                child: Icon(icon, color: AppColors.primary, size: AppSizes.iconSM),
              ),
              SizedBox(width: AppSizes.marginSM),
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
                    if (subtitle != null) ...[
                      SizedBox(height: AppSizes.marginXS),
                      Text(subtitle, style: AppFonts.caption),
                    ],
                  ],
                ),
              ),
              SizedBox(width: AppSizes.marginXS),
              Icon(
                Icons.chevron_right_rounded,
                size: AppSizes.iconSM,
                color: AppColors.textSecondary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
