import 'package:church_user/shared/widgets/app_bar/app_bar.dart';
import 'package:church_user/shared/widgets/responsive_card_grid.dart';
import 'package:church_user/core/language/l10n/generated/app_localizations.dart';
import 'package:church_user/core/app_routers/app_routes_constants.dart';
import 'package:church_user/core/theme/app_colors.dart';
import 'package:church_user/core/theme/app_fonts.dart';
import 'package:church_user/core/theme/app_sizes.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class WardDashboardPage extends StatelessWidget {
  const WardDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppAppBar.inline(
              title: AppLocalizations.of(context)!.wardDashboard,
              subtitle: AppLocalizations.of(context)!.stMarySParishMemberServices,
              actionIcon: Icons.upload_outlined,
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSizes.paddingMD,
                  vertical: AppSizes.paddingMD,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeaderBanner(context),
                    SizedBox(height: AppSizes.marginMD),
                    _buildStatsGrid(context),
                    SizedBox(height: AppSizes.marginLG),
                    _buildSectionTitle(AppLocalizations.of(context)!.wardTools),
                    SizedBox(height: AppSizes.marginSM),
                    _buildToolsGrid(context),
                    SizedBox(height: AppSizes.marginMD),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Header Banner
  Widget _buildHeaderBanner(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppSizes.paddingMD),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(AppSizes.radiusLG),
      ),
      child: Stack(
        children: [
          Positioned(
            right: 0,
            top: 0,
            child: Icon(
              Icons.add_rounded,
              color: AppColors.white.withOpacity(0.12),
              size: AppSizes.iconXL * 2,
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
                  color: AppColors.white.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(AppSizes.radiusXL),
                ),
                child: Text(
                  AppLocalizations.of(context)!.wardLeader,
                  style: AppFonts.caption.copyWith(
                    color: AppColors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              SizedBox(height: AppSizes.marginMD),
              Text(
                AppLocalizations.of(context)!.ward04KudumbaUnit,
                style: AppFonts.heading3.copyWith(
                  color: AppColors.white,
                ),
              ),
              SizedBox(height: AppSizes.marginXS),
              Text(
                AppLocalizations.of(context)!.coordinateYourAssignedFamiliesAndPrayerUnitActivities,
                style: AppFonts.caption.copyWith(
                  color: AppColors.white.withOpacity(0.9),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Stats Grid
  Widget _buildStatsGrid(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _buildStatCard(
                label: AppLocalizations.of(context)!.assignedFamilies,
                value: '42',
              ),
            ),
            SizedBox(width: AppSizes.marginMD),
            Expanded(
              child: _buildStatCard(
                label: AppLocalizations.of(context)!.meetingAttendance,
                value: '86%',
              ),
            ),
          ],
        ),
        SizedBox(height: AppSizes.marginMD),
        Row(
          children: [
            Expanded(
              child: _buildStatCard(
                label: AppLocalizations.of(context)!.visitsLogged,
                value: '12',
              ),
            ),
            SizedBox(width: AppSizes.marginMD),
            Expanded(
              child: _buildStatCard(
                label: AppLocalizations.of(context)!.collectionsLogged,
                value: '₹8,400',
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildStatCard({
    required String label,
    required String value,
  }) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppSizes.paddingMD),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppSizes.radiusMD),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: AppFonts.caption,
          ),
          SizedBox(height: AppSizes.marginXS),
          Text(
            value,
            style: AppFonts.heading3,
          ),
        ],
      ),
    );
  }

  // Section Title
  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: AppFonts.title.copyWith(
        fontSize: AppSizes.fontMD,
      ),
    );
  }

  // Tools Grid
  Widget _buildToolsGrid(BuildContext context) {
    return ResponsiveCardGrid(
      children: [
        _buildToolCard(
          icon: Icons.person_outline_rounded,
          title: AppLocalizations.of(context)!.wardFamilyDirectory,
          subtitle: AppLocalizations.of(context)!.assignedHouseholds,
          onTap: (){
            context.push(AppRoutesConstants.wardFamilyDirectoryPage);
          }
        ),
        _buildToolCard(
          icon: Icons.check_box_outlined,
          title: AppLocalizations.of(context)!.prayerMeetingAttendance,
          subtitle: AppLocalizations.of(context)!.markAttendance,
          onTap: (){
            
            context.push(AppRoutesConstants.prayerMeetingAttendancePage);

          }

        ),
        _buildToolCard(
          icon: Icons.home_outlined,
          title: AppLocalizations.of(context)!.familyVisitLog,
          subtitle: AppLocalizations.of(context)!.recordHouseVisits,
          onTap: (){
           
            context.push(AppRoutesConstants.familyVisitLogPage);

          }

        ),
        _buildToolCard(
          icon: Icons.campaign_outlined,
          title: AppLocalizations.of(context)!.wardAnnouncements,
          subtitle: AppLocalizations.of(context)!.sendWardNotices,
          onTap: (){
            
            context.push(AppRoutesConstants.wardAnnouncementsPage);

          }

        ),
        _buildToolCard(
          icon: Icons.currency_rupee_rounded,
          title: AppLocalizations.of(context)!.offlineCollectionLog,
          subtitle: AppLocalizations.of(context)!.cashReceivedAtMeetings,
          onTap: (){
            
            context.push(AppRoutesConstants.offlineCollectionLogPage);

          }

        ),
      ],
    );
  }

  // Individual Tool Card
  Widget _buildToolCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(AppSizes.paddingMD),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(AppSizes.radiusMD),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.all(AppSizes.paddingSM),
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(AppSizes.radiusSM),
              ),
              child: Icon(
                icon,
                color: AppColors.primary,
                size: AppSizes.iconMD,
              ),
            ),
            SizedBox(height: AppSizes.marginMD),
            Text(
              title,
              style: AppFonts.body.copyWith(
                fontWeight: FontWeight.w600,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: AppSizes.marginXS),
            Text(
              subtitle,
              style: AppFonts.caption,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}