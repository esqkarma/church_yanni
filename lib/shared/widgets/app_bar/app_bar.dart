
import 'package:church_user/core/theme/app_colors.dart';
import 'package:church_user/core/theme/app_fonts.dart';
import 'package:church_user/core/theme/app_sizes.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class AppAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final Widget? leading;
  final List<Widget>? actions;
  final Widget? bottom;
  final double? bottomHeight;
  final bool showBackButton;
  final bool centerTitle;
  final Color backgroundColor;
  final Color foregroundColor;
  final double elevation;
  final double? toolbarHeight;
  final VoidCallback? onBack;

  const AppAppBar({
    super.key,
    required this.title,
    this.leading,
    this.actions,
    this.bottom,
    this.bottomHeight,
    this.showBackButton = true,
    this.centerTitle = false,
    this.backgroundColor = AppColors.white,
    this.foregroundColor = AppColors.textPrimary,
    this.elevation = 0,
    this.toolbarHeight,
    this.onBack,
  });

  @override
  Size get preferredSize => Size.fromHeight(
        (toolbarHeight ?? AppSizes.appBarHeight) +
            (bottom == null ? 0 : bottomHeight ?? 48),
      );

  @override
  Widget build(BuildContext context) {
    return AppBar(
      toolbarHeight: toolbarHeight ?? AppSizes.appBarHeight,
      backgroundColor: backgroundColor,
      foregroundColor: foregroundColor,
      elevation: elevation,
      centerTitle: centerTitle,
      automaticallyImplyLeading: false,

   leading: leading ??
    (showBackButton
        ? IconButton(
            onPressed: onBack ?? () {
              if (context.canPop()) {
                context.pop();
              }
            },
            icon: Icon(
              Icons.arrow_back_ios_new_rounded,
              size: AppSizes.iconMD,
              color: foregroundColor,
            ),
          )
        : null),

      title: Text(
        title,
        style: AppFonts.title.copyWith(
          color: foregroundColor,
        ),
      ),
      actions: actions,
      bottom: bottom == null
          ? null
          : PreferredSize(
              preferredSize: Size.fromHeight(bottomHeight ?? 48),
              child: bottom!,
            ),
    );
  }
}
