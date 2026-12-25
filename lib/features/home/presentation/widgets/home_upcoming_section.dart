
import 'package:church_user/core/language/l10n/generated/app_localizations.dart';
import 'package:church_user/core/theme/app_colors.dart';
import 'package:church_user/core/theme/app_fonts.dart';
import 'package:church_user/core/theme/app_sizes.dart';
import 'package:material_ui/material_ui.dart';

class HomeUpcomingEventsSection extends StatelessWidget {
  const HomeUpcomingEventsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Padding(
      padding: EdgeInsets.only(top: AppSizes.marginLG),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Today's services
          Text(
            l10n.todaysMassServices,
            style: AppFonts.heading3,
          ),

          SizedBox(height: AppSizes.marginSM),

          _InfoCard(
            title: l10n.morningHolyQurbana,
            subtitle: l10n.timeAtVenue(MaterialLocalizations.of(context).formatTimeOfDay(const TimeOfDay(hour: 6, minute: 30)), l10n.mainChurch),
            badge: l10n.today,
          ),

          SizedBox(height: AppSizes.marginSM),

          _InfoCard(
            title: l10n.eveningPrayer,
            subtitle: l10n.timeAtVenue(MaterialLocalizations.of(context).formatTimeOfDay(const TimeOfDay(hour: 17, minute: 30)), l10n.mainChurch),
          ),

          SizedBox(height: AppSizes.marginLG),

          // Parish announcements
          Text(
            l10n.parishAnnouncements,
            style: AppFonts.heading3,
          ),

          SizedBox(height: AppSizes.marginSM),

          _InfoCard(
            title: l10n.parishFeastPreparation,
            subtitle: l10n.volunteerMeeting,
            badge: l10n.newLabel,
          ),

          SizedBox(height: AppSizes.marginSM),

          _InfoCard(
            title: l10n.obituaryNotice,
            subtitle: l10n.prayerfulRemembrance,
            badge: l10n.notice,
          ),

          SizedBox(height: AppSizes.marginLG),

          // Greetings
          Text(
            l10n.greetings,
            style: AppFonts.heading3,
          ),

          SizedBox(height: AppSizes.marginSM),

          _InfoCard(
            title: l10n.birthdayWishes,
            subtitle: l10n.birthdayBlessings,
            emoji: '🎂',
          ),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String? badge;
  final String? emoji;

  const _InfoCard({
    required this.title,
    required this.subtitle,
    this.badge,
    this.emoji,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppSizes.cardPadding),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSizes.radiusLG),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          if (emoji != null) ...[
            Text(
              emoji!,
              style: TextStyle(fontSize: AppSizes.fontXL),
            ),
            SizedBox(width: AppSizes.marginSM),
          ],

          Expanded(
              flex: 2,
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
                  style: AppFonts.caption.copyWith(
                    fontSize: AppSizes.fontXS,
                  ),
                ),
              ],
            ),
          ),

          if (badge != null)
            Flexible(
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSizes.paddingSM,
                  vertical: AppSizes.paddingXS,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFEAF0FC),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Text(
                  badge!,
                  style: AppFonts.caption.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                    fontSize: AppSizes.fontXS,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
