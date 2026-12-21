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
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSizes.paddingMD,
                  vertical: AppSizes.paddingMD,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeaderBanner(),
                    SizedBox(height: AppSizes.marginMD),
                    _buildStatsGrid(),
                    SizedBox(height: AppSizes.marginLG),
                    _buildSectionTitle('Ward tools'),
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

  // App Bar
  Widget _buildAppBar() {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSizes.paddingMD,
        vertical: AppSizes.paddingSM,
      ),
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border(
          bottom: BorderSide(
            color: AppColors.divider,
          ),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Ward Dashboard',
                  style: AppFonts.title,
                ),
                SizedBox(height: AppSizes.marginXS),
                Text(
                  'St. Mary’s Parish · Member services',
                  style: AppFonts.caption,
                ),
              ],
            ),
          ),
          SizedBox(width: AppSizes.marginSM),
          GestureDetector(
            onTap: () {
              // TODO: Handle action
            },
            child: Container(
              padding: EdgeInsets.all(AppSizes.paddingSM),
              decoration: BoxDecoration(
                color: AppColors.background,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.upload_outlined,
                color: AppColors.textPrimary,
                size: AppSizes.iconMD,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Header Banner
  Widget _buildHeaderBanner() {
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
                  'WARD LEADER',
                  style: AppFonts.caption.copyWith(
                    color: AppColors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              SizedBox(height: AppSizes.marginMD),
              Text(
                'Ward 04 · Kudumba Unit',
                style: AppFonts.heading3.copyWith(
                  color: AppColors.white,
                ),
              ),
              SizedBox(height: AppSizes.marginXS),
              Text(
                'Coordinate your assigned families and prayer unit activities.',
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
  Widget _buildStatsGrid() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _buildStatCard(
                label: 'Assigned families',
                value: '42',
              ),
            ),
            SizedBox(width: AppSizes.marginMD),
            Expanded(
              child: _buildStatCard(
                label: 'Meeting attendance',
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
                label: 'Visits logged',
                value: '12',
              ),
            ),
            SizedBox(width: AppSizes.marginMD),
            Expanded(
              child: _buildStatCard(
                label: 'Collections logged',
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
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: AppSizes.marginMD,
      crossAxisSpacing: AppSizes.marginMD,
      childAspectRatio: 0.9,
      children: [
        _buildToolCard(
          icon: Icons.person_outline_rounded,
          title: 'Ward Family Directory',
          subtitle: 'Assigned households',
          onTap: (){
            context.push(AppRoutesConstants.wardFamilyDirectoryPage);
          }
        ),
        _buildToolCard(
          icon: Icons.check_box_outlined,
          title: 'Prayer Meeting Attendance',
          subtitle: 'Mark attendance',
          onTap: (){
            
            context.push(AppRoutesConstants.prayerMeetingAttendancePage);

          }

        ),
        _buildToolCard(
          icon: Icons.home_outlined,
          title: 'Family Visit Log',
          subtitle: 'Record house visits',
          onTap: (){
           
            context.push(AppRoutesConstants.familyVisitLogPage);

          }

        ),
        _buildToolCard(
          icon: Icons.campaign_outlined,
          title: 'Ward Announcements',
          subtitle: 'Send ward notices',
          onTap: (){
            
            context.push(AppRoutesConstants.wardAnnouncementsPage);

          }

        ),
        _buildToolCard(
          icon: Icons.currency_rupee_rounded,
          title: 'Offline Collection Log',
          subtitle: 'Cash received at meetings',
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