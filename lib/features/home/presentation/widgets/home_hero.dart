
import 'package:church_user/core/language/l10n/generated/app_localizations.dart';
import 'package:church_user/core/theme/app_colors.dart';
import 'package:church_user/core/theme/app_fonts.dart';
import 'package:church_user/core/theme/app_sizes.dart';
import 'package:material_ui/material_ui.dart';

class HomeHero extends StatelessWidget {
  final String userName;

  const HomeHero({
    super.key,
    required this.userName,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Welcome banner
        Container(
          padding: EdgeInsets.all(AppSizes.cardPadding),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [
                Color(0xFF183D72),
                Color(0xFF3767A5),
              ],
            ),
            borderRadius: BorderRadius.circular(AppSizes.radiusXL),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSizes.paddingSM,
                  vertical: AppSizes.paddingXS,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Text(
                  '✦ ${l10n.secondSundayAdvent}',
                  style: AppFonts.caption.copyWith(
                    color: AppColors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              SizedBox(height: AppSizes.marginMD),

              Text(
                l10n.peaceBeWithYou(userName),
                style: AppFonts.heading3.copyWith(
                  color: AppColors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),

              SizedBox(height: AppSizes.marginXS),

              Text(
                l10n.stayConnected,
                style: AppFonts.caption.copyWith(
                  color: AppColors.white,
                ),
              ),
            ],
          ),
        ),

        SizedBox(height: AppSizes.marginMD),

        // Live Qurbana card
        Container(
          padding: EdgeInsets.all(AppSizes.cardPadding),
          decoration: BoxDecoration(
            color: const Color(0xFFFFF4F1),
            borderRadius: BorderRadius.circular(AppSizes.radiusLG),
            border: Border.all(
              color: AppColors.secondaryLight,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                flex: 2,
                    child: Text(
                      '● ${l10n.liveHolyQurbana}',
                      style: AppFonts.caption.copyWith(
                        color: const Color(0xFFAA5149),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Flexible(
                    child: Text(
                      MaterialLocalizations.of(context).formatTimeOfDay(const TimeOfDay(hour: 10, minute: 0)),
                      style: AppFonts.caption.copyWith(
                        fontSize: AppSizes.fontXS,
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: AppSizes.marginSM),

              Text(
                l10n.joinLiveCelebration,
                style: AppFonts.caption,
              ),

              SizedBox(height: AppSizes.marginSM),

              ConstrainedBox(
                constraints: BoxConstraints(minHeight: AppSizes.buttonHeight * 0.7),
                child: ElevatedButton.icon(
                  onPressed: () {
                    // TODO: Open live stream.
                  },
                  icon: Icon(
                    Icons.play_arrow_rounded,
                    size: AppSizes.iconSM,
                  ),
                  label: Text(l10n.watchLive),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: AppColors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        AppSizes.radiusMD,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
