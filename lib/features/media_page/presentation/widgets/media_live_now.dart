import 'package:church_user/core/language/l10n/generated/app_localizations.dart';
import 'package:church_user/core/theme/app_colors.dart';
import 'package:church_user/core/theme/app_fonts.dart';
import 'package:church_user/core/theme/app_sizes.dart';
import 'package:church_user/features/media_page/presentation/widgets/media_action_button.dart';
import 'package:church_user/features/media_page/presentation/widgets/media_card_widget.dart';
import 'package:church_user/features/media_page/presentation/widgets/media_player_widget.dart';
import 'package:flutter/widgets.dart';

class MediaLiveNow extends StatelessWidget {
  final AppLocalizations l10n;

  const MediaLiveNow({super.key, required this.l10n});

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
                  l10n.liveNowHolyQurbana,
                  style: AppFonts.body.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                
                // Replaced hardcoded 3 with your standard spacing
                SizedBox(height: AppSizes.marginXS),

                Text(
                  '${l10n.mainChurch} · ${l10n.watchCurrentStream}',
                  style: AppFonts.caption.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                
                SizedBox(height: AppSizes.marginSM),
                
                MediaPlayerWidget(),
              ],
            ),
          ),

          SizedBox(width: AppSizes.paddingSM),
          
       
        ],
      ),
    );
  }
}