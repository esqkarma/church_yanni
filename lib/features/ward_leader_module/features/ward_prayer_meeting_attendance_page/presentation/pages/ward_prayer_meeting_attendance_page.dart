import 'package:church_user/shared/widgets/app_bar/app_bar.dart';
import 'package:church_user/core/language/l10n/generated/app_localizations.dart';
import 'package:church_user/core/theme/app_colors.dart';
import 'package:church_user/core/theme/app_fonts.dart';
import 'package:church_user/core/theme/app_sizes.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';



class PrayerMeetingAttendancePage extends StatefulWidget {
  const PrayerMeetingAttendancePage({super.key});

  @override
  State<PrayerMeetingAttendancePage> createState() =>
      _PrayerMeetingAttendancePageState();
}

class _PrayerMeetingAttendancePageState
    extends State<PrayerMeetingAttendancePage> {
  final TextEditingController _dateController = TextEditingController();

  int _selectedModeIndex = 0;

  List<String> get _modes => [
    AppLocalizations.of(context)!.family,
    AppLocalizations.of(context)!.member,
    AppLocalizations.of(context)!.qrScan,
  ];

  @override
  void dispose() {
    _dateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppAppBar.inline(
              title: AppLocalizations.of(context)!.prayerMeetingAttendance,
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
                    _buildHeader(),
                    SizedBox(height: AppSizes.marginMD),
                    _buildMeetingDateField(),
                    SizedBox(height: AppSizes.marginMD),
                    _buildModeSwitcher(),
                    SizedBox(height: AppSizes.marginMD),
                    _buildAttendanceList(),
                    SizedBox(height: AppSizes.marginLG),
                    _buildSaveButton(),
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

  // Header
  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context)!.wardPrayerMeeting,
          style: AppFonts.heading3,
        ),
        SizedBox(height: AppSizes.marginXS),
        Text(
          AppLocalizations.of(context)!.monthlyKudumbaKoottayimaMarkFamilyWiseOrMemberWiseAttendance,
          style: AppFonts.bodySecondary,
        ),
      ],
    );
  }

  // Meeting Date Field
  Widget _buildMeetingDateField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context)!.meetingDate,
          style: AppFonts.body.copyWith(
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: AppSizes.marginSM),
        GestureDetector(
          onTap: () {
            // TODO: Show date picker
          },
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: AppSizes.paddingMD,
              vertical: AppSizes.paddingMD,
            ),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(AppSizes.radiusMD),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    _dateController.text.isEmpty
                        ? AppLocalizations.of(context)!.ddMmYyyy
                        : _dateController.text,
                    style: AppFonts.body.copyWith(
                      color: _dateController.text.isEmpty
                          ? AppColors.textLight
                          : AppColors.textPrimary,
                    ),
                  ),
                ),
                Icon(
                  Icons.calendar_today_outlined,
                  color: AppColors.textSecondary,
                  size: AppSizes.iconSM,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // Mode Switcher (Family / Member / QR Scan)
  Widget _buildModeSwitcher() {
    return Container(
      padding: EdgeInsets.all(AppSizes.paddingXS),
      decoration: BoxDecoration(
        color: AppColors.divider.withOpacity(0.5),
        borderRadius: BorderRadius.circular(AppSizes.radiusMD),
      ),
      child: Row(
        children: List.generate(_modes.length, (index) {
          final isSelected = _selectedModeIndex == index;

          return Expanded(
            child: GestureDetector(
              onTap: () {
                // TODO: Handle mode switch
              },
              child: Container(
                padding: EdgeInsets.symmetric(
                  vertical: AppSizes.paddingSM,
                ),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.white
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(AppSizes.radiusSM),
                ),
                child: Center(
                  child: Text(
                    _modes[index],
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

  // Attendance List
  Widget _buildAttendanceList() {
    return Column(
      children: [
        _buildFamilyAttendanceTile(
          houseName: 'Karma House',
          memberCount: AppLocalizations.of(context)!.label4Members,
        ),
        const Divider(),
        _buildFamilyAttendanceTile(
          houseName: 'Thomas Villa',
          memberCount: AppLocalizations.of(context)!.label3Members,
        ),
        const Divider(),
        _buildFamilyAttendanceTile(
          houseName: 'Grace Cottage',
          memberCount: AppLocalizations.of(context)!.label5Members,
        ),
        const Divider(),
        _buildFamilyAttendanceTile(
          houseName: 'Rose House',
          memberCount: AppLocalizations.of(context)!.label2Members,
        ),
      ],
    );
  }

  // Individual Family Attendance Tile
  Widget _buildFamilyAttendanceTile({
    required String houseName,
    required String memberCount,
  }) {
    return InkWell(
      onTap: () {
        // TODO: Toggle attendance checkbox
      },
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: AppSizes.paddingMD),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    houseName,
                    style: AppFonts.body.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: AppSizes.marginXS),
                  Text(
                    memberCount,
                    style: AppFonts.caption,
                  ),
                ],
              ),
            ),
            SizedBox(width: AppSizes.marginSM),
            Container(
              width: AppSizes.iconMD,
              height: AppSizes.iconMD,
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(AppSizes.radiusSM),
                border: Border.all(color: AppColors.border),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Save Attendance Button
  Widget _buildSaveButton() {
    return ConstrainedBox(
      constraints: BoxConstraints(
        minWidth: double.infinity,
        minHeight: AppSizes.buttonHeight,
      ),
      child: ElevatedButton(
        onPressed: () {
          // TODO: Save attendance
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSizes.radiusMD),
          ),
        ),
        child: Text(
          AppLocalizations.of(context)!.saveAttendance,
          style: AppFonts.button,
        ),
      ),
    );
  }

}