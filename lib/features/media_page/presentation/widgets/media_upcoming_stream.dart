import 'package:church_user/core/language/l10n/generated/app_localizations.dart';
import 'package:church_user/core/theme/app_colors.dart';
import 'package:church_user/core/theme/app_fonts.dart';
import 'package:church_user/core/theme/app_sizes.dart';
import 'package:church_user/features/media_page/presentation/widgets/media_action_button.dart';
import 'package:church_user/features/media_page/presentation/widgets/media_card_widget.dart';
import 'package:flutter/widgets.dart';

class MediaUpcomingStream extends StatelessWidget {
  final String title;
  final String subtitle;
  final AppLocalizations l10n;
  
  const new({super.key,required this.title,required this.subtitle,required this.l10n});

  @override
  Widget build(BuildContext context) {
    return MediaCardWidget(
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppFonts.body.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),

                SizedBox(height: AppSizes.marginXS),

                Text(
                  subtitle,
                  style: AppFonts.caption.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),

          SizedBox(width: AppSizes.paddingSM),

          Flexible(child: MediaActionButton(onPressed: () {}, label: l10n.remindMe))
        
        ],
      ),
    );
  }
}