
import 'dart:ui';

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

    return 76 + MediaQuery.of(context).viewPadding.bottom;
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
      (Icons.house_rounded, l10n.home),
      (Icons.play_arrow_outlined, l10n.media),
      (Icons.payment_rounded, l10n.pay),
      (Icons.calendar_month_rounded, l10n.calendar),
      (Icons.person_rounded, l10n.profile),
    ];

    final radius = BorderRadius.circular(AppSizes.radiusLG);

    return SafeArea(
      top: false,
      child: Container(
        margin: EdgeInsets.fromLTRB(
          AppSizes.paddingXS,
          0,
          AppSizes.paddingXS,
          AppSizes.paddingXS,
        ),
        decoration: BoxDecoration(
          borderRadius: radius,
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.10),
              blurRadius: AppSizes.paddingMD,
              offset: Offset(0, AppSizes.paddingXS),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: radius,
          child: BackdropFilter(
            filter: ImageFilter.blur(
              sigmaX: 14,
              sigmaY: 14,
            ),
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: AppSizes.paddingXS,
                vertical: AppSizes.paddingXS,
              ),
              decoration: BoxDecoration(
                color: AppColors.white.withValues(alpha: 0.90),
                borderRadius: radius,
                border: Border.all(
                  color: AppColors.border,
                ),
              ),
              child: Row(
                children: List.generate(items.length, (index) {
                  final isSelected =
                      navigationShell.currentIndex == index;

                  final item = items[index];

                  return Expanded(
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () {
                        navigationShell.goBranch(
                          index,
                          initialLocation:
                              index == navigationShell.currentIndex,
                        );
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: EdgeInsets.symmetric(
                          vertical: AppSizes.paddingXS,
                        ),
                        margin: EdgeInsets.symmetric(
                          horizontal: AppSizes.paddingXS,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.primary
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(
                            AppSizes.radiusMD,
                          ),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              item.$1,
                              size: AppSizes.iconSM,
                              color: isSelected
                                  ? AppColors.white
                                  : AppColors.textSecondary,
                            ),
                            SizedBox(height: AppSizes.paddingXS),
                            Text(
                              item.$2,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppFonts.caption.copyWith(
                                color: isSelected
                                    ? AppColors.white
                                    : AppColors.textSecondary,
                                fontWeight: isSelected
                                    ? FontWeight.w600
                                    : FontWeight.w400,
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
        ),
      ),
    );
  }
}
