import 'package:church_user/core/app_routers/app_routes_constants.dart';
import 'package:church_user/shared/widgets/calendar_widget/calendar_widget.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../../../core/theme/app_sizes.dart';

class CalendarPage extends StatefulWidget {
  const CalendarPage({super.key});

  @override
  State<CalendarPage> createState() => _CalendarPageState();
}

class _CalendarPageState extends State<CalendarPage> {
  int _selectedViewIndex = 0;

  final List<String> _views = ['Month', 'Week', 'List'];
void navTo(){
context.push(AppRoutesConstants.eventDetailsRegistrationPage);
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: AppSizes.paddingMD,
            vertical: AppSizes.paddingMD,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              SizedBox(height: AppSizes.marginMD),
              _buildViewSwitcher(),
              SizedBox(height: AppSizes.marginMD),
               CalendarWidget(
                onTap: navTo,
              ),
              SizedBox(height: AppSizes.marginLG),
              _buildUpcomingEventsSection(),
              SizedBox(height: AppSizes.marginMD),
            ],
          ),
        ),
      ),
    );
  }

  // Header
  Widget _buildHeader() {
    return Text(
      'Parish calendar',
      style: AppFonts.heading3,
    );
  }

  // View Switcher (Month / Week / List)
  Widget _buildViewSwitcher() {
    return Container(
      padding: EdgeInsets.all(AppSizes.paddingXS),
      decoration: BoxDecoration(
        color: AppColors.divider,
        borderRadius: BorderRadius.circular(AppSizes.radiusMD),
      ),
      child: Row(
        children: List.generate(_views.length, (index) {
          final isSelected = _selectedViewIndex == index;

          return Expanded(
            child: GestureDetector(
              onTap: () {
                // TODO: Handle view switch
              },
              child: Container(
                padding: EdgeInsets.symmetric(
                  vertical: AppSizes.paddingSM,
                ),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.white
                      : AppColors.divider,
                  borderRadius: BorderRadius.circular(AppSizes.radiusSM),
                ),
                child: Center(
                  child: Text(
                    _views[index],
                    style: AppFonts.caption.copyWith(
                      color: isSelected
                          ? AppColors.primary
                          : AppColors.textSecondary,
                      fontWeight:
                          isSelected ? FontWeight.w600 : FontWeight.w400,
                    ),
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  // Upcoming Events Section
  Widget _buildUpcomingEventsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Upcoming events',
          style: AppFonts.title.copyWith(
            fontSize: AppSizes.fontMD,
          ),
        ),
        SizedBox(height: AppSizes.marginSM),
        _buildEventTile(
          title: 'Holy Qurbana',
          subtitle: 'Daily · 6:30 AM',
          badge: 'Mass',
        ),
        SizedBox(height: AppSizes.marginSM),
        _buildEventTile(
          title: 'Ward prayer meeting',
          subtitle: 'Ward 2 · 7:00 PM',
          badge: 'Ward',
        ),
      ],
    );
  }

  // Individual Event Tile
  Widget _buildEventTile({
    required String title,
    required String subtitle,
    required String badge,
  }) {
    return InkWell(
      onTap: () {
        // TODO: View event details
      },
      child: Container(
        padding: EdgeInsets.all(AppSizes.paddingMD),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(AppSizes.radiusMD),
          border: Border.all(color: AppColors.border),
        ),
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
                    ),
                  ),
                  SizedBox(height: AppSizes.marginXS),
                  Text(
                    subtitle,
                    style: AppFonts.caption,
                  ),
                ],
              ),
            ),
            SizedBox(width: AppSizes.marginSM),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: AppSizes.paddingSM,
                vertical: AppSizes.paddingXS,
              ),
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(AppSizes.radiusXL),
              ),
              child: Text(
                badge,
                style: AppFonts.caption.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}