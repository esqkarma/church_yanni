
import 'package:church_user/core/app_routers/app_routes_constants.dart';
import 'package:church_user/core/language/l10n/generated/app_localizations.dart';
import 'package:church_user/core/theme/app_colors.dart';
import 'package:church_user/core/theme/app_fonts.dart';
import 'package:church_user/core/theme/app_sizes.dart';
import 'package:church_user/shared/app_bar/app_bar.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class MediaPage extends StatelessWidget {
  const MediaPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: EdgeInsets.all(AppSizes.paddingMD),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  AppAppBar(title: l10n.liveAndMedia),

                  SizedBox(height: AppSizes.paddingXS),

                  Text(
                    l10n.memberServices,
                    style: AppFonts.caption.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),

                  SizedBox(height: AppSizes.paddingMD),

                  _buildLiveBanner(l10n),
                  SizedBox(height: AppSizes.paddingSM),

                  _buildLiveNowCard(l10n),
                  SizedBox(height: AppSizes.paddingLG),

                  _buildSectionTitle(l10n.exploreMedia),
                  SizedBox(height: AppSizes.paddingSM),

                  _buildExploreMedia(l10n,(){
                     context.push(AppRoutesConstants.recordedMediaPage);
                  }),
                  SizedBox(height: AppSizes.paddingLG),

                  _buildSectionTitle(l10n.upcomingStreams),
                  SizedBox(height: AppSizes.paddingSM),

                  _buildUpcomingStream(
                    title: l10n.parishNovena,
                    subtitle: '${l10n.friday} · 6:00 PM',
                    buttonLabel: l10n.remindMe,
                  ),

                  SizedBox(height: AppSizes.paddingSM),

                  _buildUpcomingStream(
                    title: l10n.annualParishFeast,
                    subtitle: '${l10n.nextSunday} · 9:00 AM',
                    buttonLabel: l10n.remindMe,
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

  Widget _buildLiveBanner(AppLocalizations l10n) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppSizes.paddingLG),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.primary,
            AppColors.primary.withValues(alpha: 0.85),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(AppSizes.radiusLG),
      ),
      child: Stack(
        children: [
          Positioned(
            right: 0,
            top: -12,
            child: Icon(
              Icons.add,
              size: 90,
              color: Colors.white.withValues(alpha: 0.07),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSizes.paddingSM,
                  vertical: AppSizes.paddingXS,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Text(
                  l10n.liveStream,
                  style: AppFonts.caption.copyWith(
                    color: AppColors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),

              SizedBox(height: AppSizes.paddingSM),

              Text(
                l10n.worshipTogether,
                style: AppFonts.heading2.copyWith(
                  color: AppColors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),

              SizedBox(height: AppSizes.paddingXS),

              Text(
                l10n.watchParishServices,
                style: AppFonts.bodySecondary.copyWith(
                  color: AppColors.white.withValues(alpha: 0.9),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLiveNowCard(AppLocalizations l10n) {
    return _buildCard(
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

                SizedBox(height: 3),

                Text(
                  '${l10n.mainChurch} · ${l10n.watchCurrentStream}',
                  style: AppFonts.caption.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),

          SizedBox(width: AppSizes.paddingSM),

          _buildActionButton(
            label: l10n.watchLive,
            onPressed: () {
              // TODO: Open live stream
            },
          ),
        ],
      ),
    );
  }

  Widget _buildExploreMedia(AppLocalizations l10n,VoidCallback onTap) {
    return Row(
      children: [
        Expanded(
          child: _buildMediaCard(
            icon: Icons.play_arrow_rounded,
            title: l10n.recordedSermons,
            subtitle: l10n.pastServicesAndTalks,
            onTap: onTap
          ),
        ),

        SizedBox(width: AppSizes.paddingSM),

        Expanded(
          child: _buildMediaCard(
            icon: Icons.music_note_rounded,
            title: l10n.audioPrayerLibrary,
            subtitle: l10n.prayersAndNovenas,
            onTap: () {
              // TODO: Open audio prayer library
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
      child: _buildCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 38,
              height: 38,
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

            SizedBox(height: 3),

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

  Widget _buildUpcomingStream({
    required String title,
    required String subtitle,
    required String buttonLabel,
  }) {
    return _buildCard(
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

                SizedBox(height: 3),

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

          _buildActionButton(
            label: buttonLabel,
            onPressed: () {
              // TODO: Schedule stream reminder
            },
          ),
        ],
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

  Widget _buildCard({required Widget child}) {
    return Container(
      padding: EdgeInsets.all(AppSizes.paddingMD),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppSizes.radiusLG),
        border: Border.all(
          color: AppColors.border,
          width: 0.8,
        ),
      ),
      child: child,
    );
  }

  Widget _buildActionButton({
    required String label,
    required VoidCallback onPressed,
  }) {
    return Material(
      color: AppColors.primary.withValues(alpha: 0.06),
      borderRadius: BorderRadius.circular(30),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(30),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppSizes.paddingSM,
            vertical: AppSizes.paddingSM,
          ),
          child: Text(
            label,
            style: AppFonts.caption.copyWith(
              color: AppColors.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}
