
import 'package:church_user/core/language/l10n/generated/app_localizations.dart';
import 'package:church_user/core/theme/app_colors.dart';
import 'package:church_user/core/theme/app_fonts.dart';
import 'package:church_user/core/theme/app_sizes.dart';
import 'package:material_ui/material_ui.dart';

class BottomNavBar extends StatelessWidget {
  final dynamic navigationShell;

  const BottomNavBar({
    super.key,
    required this.navigationShell,
  });

  static final ValueNotifier<bool> hidden = ValueNotifier<bool>(false);

  static void hide() => hidden.value = true;

  static void show() => hidden.value = false;

  static double overlap(BuildContext context) {
    if (hidden.value) return 0;

    return AppSizes.bottomNavHeight + MediaQuery.of(context).viewPadding.bottom;
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: hidden,
      builder: (context, isHidden, _) {
        if (isHidden) return const SizedBox.shrink();

        return _buildBar(context);
      },
    );
  }

  Widget _buildBar(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final items = [
      (Icons.home_rounded, l10n.home),
      (Icons.play_circle_outline_rounded, l10n.media),
      (Icons.payment_rounded, l10n.pay),
      (Icons.calendar_month_rounded, l10n.calendar),
      (Icons.person_rounded, l10n.profile),
    ];

    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border(
          top: BorderSide(
            color: AppColors.border,
            width: 1,
          ),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppSizes.paddingXS,
            vertical: AppSizes.paddingXS,
          ),
          child: Row(
            children: List.generate(items.length, (index) {
              final isSelected =
                  navigationShell.currentIndex == index;

              final item = items[index];

              return Expanded(
                child: InkWell(
                  borderRadius: BorderRadius.circular(
                    AppSizes.radiusMD,
                  ),
                  onTap: () {
                    navigationShell.goBranch(
                      index,
                      initialLocation:
                          index == navigationShell.currentIndex,
                    );
                  },
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: AppSizes.paddingXS,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          item.$1,
                          size: AppSizes.iconMD,
                          color: isSelected
                              ? AppColors.primary
                              : AppColors.textSecondary,
                        ),
                        SizedBox(height: AppSizes.marginXS),
                        Text(
                          item.$2,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppFonts.caption.copyWith(
                            color: isSelected
                                ? AppColors.primary
                                : AppColors.textSecondary,
                            fontWeight: isSelected
                                ? FontWeight.w600
                                : FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
