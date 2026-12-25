import 'package:church_user/core/language/l10n/generated/app_localizations.dart';
import 'package:church_user/core/theme/app_colors.dart';
import 'package:church_user/core/theme/app_fonts.dart';
import 'package:church_user/core/theme/app_sizes.dart';
import 'package:material_ui/material_ui.dart';



class HomeStats extends StatelessWidget {
  const HomeStats({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _StatCard(
            icon: '🗓️',
            count: '3',
            label: AppLocalizations.of(context)!.upcomingEvents,
          ),
        ),
        SizedBox(width: AppSizes.marginSM),
        Expanded(
          child: _StatCard(
            icon: '🙏',
            count: '2',
            label: AppLocalizations.of(context)!.prayerRequests2,
          ),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final String icon;
  final String count;
  final String label;

  const _StatCard({
    required this.icon,
    required this.count,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppSizes.cardPadding),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSizes.radiusLG),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            icon,
            style: TextStyle(fontSize: AppSizes.fontLG),
          ),

          SizedBox(height: AppSizes.marginXS),

          Text(
            count,
            style: AppFonts.title.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),

          SizedBox(height: AppSizes.marginXS),

          Text(
            label,
            style: AppFonts.caption.copyWith(
              fontSize: AppSizes.fontXS,
            ),
          ),
        ],
      ),
    );
  }
}