
import 'package:church_user/core/app_routers/app_routes_constants.dart';
import 'package:church_user/core/language/l10n/generated/app_localizations.dart';
import 'package:church_user/core/theme/app_colors.dart';
import 'package:church_user/core/theme/app_fonts.dart';
import 'package:church_user/core/theme/app_sizes.dart';
import 'package:church_user/features/media_page/presentation/bloc/media_player_bloc.dart';
import 'package:church_user/features/media_page/presentation/bloc/media_player_event.dart';
import 'package:church_user/features/media_page/presentation/widgets/media_card_widget.dart';
import 'package:church_user/features/media_page/presentation/widgets/media_live_banner.dart';
import 'package:church_user/features/media_page/presentation/widgets/media_live_now.dart';
import 'package:church_user/features/media_page/presentation/widgets/media_player_widget.dart';
import 'package:church_user/features/media_page/presentation/widgets/media_upcoming_stream.dart';
import 'package:church_user/shared/widgets/app_bar/app_bar.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class MediaPage extends StatefulWidget {
  const MediaPage({super.key});

  @override
  State<MediaPage> createState() => _MediaPageState();
}

class _MediaPageState extends State<MediaPage> {



  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final  bool isLive = true;

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar:  AppAppBar(title: l10n.liveAndMedia,showBackButton: false,),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: EdgeInsets.all(AppSizes.paddingMD),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                 

                  SizedBox(height: AppSizes.paddingXS),

                  Text(
                    l10n.memberServices,
                    style: AppFonts.caption.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),

                  SizedBox(height: AppSizes.paddingMD),

                  MediaLiveBanner(),
                  SizedBox(height: AppSizes.paddingSM),
                MediaLiveNow(l10n: l10n),
         

              
                  SizedBox(height: AppSizes.paddingLG),


                  _buildSectionTitle(l10n.exploreMedia),
                  SizedBox(height: AppSizes.paddingSM),

                  _buildExploreMedia(l10n,),
                  SizedBox(height: AppSizes.paddingLG),

                  _buildSectionTitle(l10n.upcomingStreams),
                  SizedBox(height: AppSizes.paddingSM),

                  MediaUpcomingStream(
                    title: l10n.parishNovena,
                    subtitle: l10n.dayAtTime(
                      l10n.friday,
                      MaterialLocalizations.of(context).formatTimeOfDay(
                        const TimeOfDay(hour: 18, minute: 0),
                      ),
                    ),
                    l10n: l10n,
                  ),
                  SizedBox(height: AppSizes.paddingSM),

                  MediaUpcomingStream(
                    title: l10n.annualParishFeast,
                    subtitle: l10n.dayAtTime(
                      l10n.nextSunday,
                      MaterialLocalizations.of(context).formatTimeOfDay(
                        const TimeOfDay(hour: 9, minute: 0),
                      ),
                    ),
                    l10n: l10n,
                  ),
            

                  SizedBox(height: AppSizes.paddingLG),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExploreMedia(AppLocalizations l10n) {
    return Row(
      children: [
        Expanded(
          child: _buildMediaCard(
            icon: Icons.play_arrow_rounded,
            title: l10n.recordedSermons,
            subtitle: l10n.pastServicesAndTalks,
            onTap: (){
               context.read<MediaPlayerBloc>().add(PauseMedia());
                     context.push(AppRoutesConstants.mediaPage+AppRoutesConstants.recordedVideoPage);

            }
          ),
        ),

        SizedBox(width: AppSizes.paddingSM),

        Expanded(
          child: _buildMediaCard(
            icon: Icons.music_note_rounded,
            title: l10n.audioPrayerLibrary,
            subtitle: l10n.prayersAndNovenas,
            onTap: () {
                     context.push(AppRoutesConstants.mediaPage+AppRoutesConstants.recordedAudioPage);
              
            },
          ),
        ),
      ],
    );
  }

  Widget _buildMediaCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppSizes.radiusLG),
      child: MediaCardWidget(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: AppSizes.iconTileSize,
              height: AppSizes.iconTileSize,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.07),
                borderRadius: BorderRadius.circular(AppSizes.radiusMD),
              ),
              child: Icon(
                icon,
                color: AppColors.primary,
                size: AppSizes.iconMD,
              ),
            ),

            SizedBox(height: AppSizes.paddingSM),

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
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: AppFonts.body.copyWith(
        color: AppColors.textPrimary,
        fontWeight: FontWeight.w700,
      ),
    );
  }
}
