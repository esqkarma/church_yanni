import 'package:church_user/shared/widgets/app_textfields/app_dropdown.dart';
import 'package:church_user/shared/widgets/app_textfields/app_field_label.dart';
import 'package:church_user/shared/widgets/app_bar/app_bar.dart';
import 'package:church_user/core/language/l10n/generated/app_localizations.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../../../core/theme/app_sizes.dart';

class FacilityBookingPage extends StatefulWidget {
  const FacilityBookingPage({super.key});

  @override
  State<FacilityBookingPage> createState() => _FacilityBookingPageState();
}

class _FacilityBookingPageState extends State<FacilityBookingPage> {
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _attendanceController = TextEditingController();

  String? _selectedFacility = 'Parish Auditorium';
  String? _selectedTimeSlot = 'Morning';
  String? _selectedEventPurpose = 'Wedding Reception';

  @override
  void dispose() {
    _dateController.dispose();
    _attendanceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppAppBar.inline(
              title: AppLocalizations.of(context)!.facilityBooking,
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
                    _buildBookingDateField(),
                    SizedBox(height: AppSizes.marginMD),
                    _buildFacilityDropdown(),
                    SizedBox(height: AppSizes.marginMD),
                    _buildTimeSlotDropdown(),
                    SizedBox(height: AppSizes.marginMD),
                    _buildEventPurposeDropdown(),
                    SizedBox(height: AppSizes.marginMD),
                    _buildExpectedAttendanceField(),
                    SizedBox(height: AppSizes.marginMD),
                    _buildRentSummaryCard(),
                    SizedBox(height: AppSizes.marginLG),
                    _buildContinueButton(),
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
    return Text(
      AppLocalizations.of(context)!.bookingRequest,
      style: AppFonts.heading3,
    );
  }

  // Booking Date Field
  Widget _buildBookingDateField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppFieldLabel(AppLocalizations.of(context)!.bookingDate),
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

  // Facility Dropdown
  Widget _buildFacilityDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppFieldLabel(AppLocalizations.of(context)!.facilityItem),
        AppDropdown(
          optionLabel: _optionLabel,
          value: _selectedFacility,
          items: [
            'Parish Auditorium',
            'Mini Hall',
            'Parish Ground',
          ],
          onChanged: (newValue) {
            setState(() {
              _selectedFacility = newValue;
            });
          },
        ),
      ],
    );
  }

  // Time Slot Dropdown
  Widget _buildTimeSlotDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppFieldLabel(AppLocalizations.of(context)!.timeSlot),
        AppDropdown(
          optionLabel: _optionLabel,
          value: _selectedTimeSlot,
          items: [
            'Morning',
            'Afternoon',
            'Evening',
            'Full Day',
          ],
          onChanged: (newValue) {
            setState(() {
              _selectedTimeSlot = newValue;
            });
          },
        ),
      ],
    );
  }

  // Event Purpose Dropdown
  Widget _buildEventPurposeDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppFieldLabel(AppLocalizations.of(context)!.eventPurpose),
        AppDropdown(
          optionLabel: _optionLabel,
          value: _selectedEventPurpose,
          items: [
            'Wedding Reception',
            'Family Gathering',
            'Parish Event',
            'Seminar / Meeting',
          ],
          onChanged: (newValue) {
            setState(() {
              _selectedEventPurpose = newValue;
            });
          },
        ),
      ],
    );
  }

  // Expected Attendance Field
  Widget _buildExpectedAttendanceField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppFieldLabel(AppLocalizations.of(context)!.expectedAttendance),
        Container(
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(AppSizes.radiusMD),
            border: Border.all(color: AppColors.border),
          ),
          child: TextField(
            controller: _attendanceController,
            keyboardType: TextInputType.number,
            style: AppFonts.body,
            decoration: InputDecoration(
              hintText: AppLocalizations.of(context)!.numberOfGuests,
              hintStyle: AppFonts.bodySecondary.copyWith(
                color: AppColors.textLight,
              ),
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(
                horizontal: AppSizes.paddingMD,
                vertical: AppSizes.paddingMD,
              ),
            ),
          ),
        ),
      ],
    );
  }

  // Rent Summary Card
  Widget _buildRentSummaryCard() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppSizes.paddingMD),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppSizes.radiusMD),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  AppLocalizations.of(context)!.calculatedRent,
                  style: AppFonts.bodySecondary,
                ),
              ),
              SizedBox(width: AppSizes.marginSM),
              Flexible(
                child: Text(
                  '₹5,000',
                  textAlign: TextAlign.end,
                  style: AppFonts.body.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: AppSizes.marginSM),
          const Divider(),
          SizedBox(height: AppSizes.marginSM),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  AppLocalizations.of(context)!.refundableSecurityDeposit,
                  style: AppFonts.bodySecondary,
                ),
              ),
              SizedBox(width: AppSizes.marginSM),
              Flexible(
                child: Text(
                  '₹2,000',
                  textAlign: TextAlign.end,
                  style: AppFonts.body.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Continue Button
  Widget _buildContinueButton() {
    return ConstrainedBox(
      constraints: BoxConstraints(
        minWidth: double.infinity,
        minHeight: AppSizes.buttonHeight,
      ),
      child: ElevatedButton(
        onPressed: () {
          // TODO: Check availability & continue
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
          AppLocalizations.of(context)!.continueAction,
          style: AppFonts.button,
        ),
      ),
    );
  }

  String _optionLabel(String value) => switch (value) {
    "Parish Auditorium" => AppLocalizations.of(context)!.parishAuditorium,
    "Morning" => AppLocalizations.of(context)!.morning,
    "Wedding Reception" => AppLocalizations.of(context)!.weddingReception,
    "Mini Hall" => AppLocalizations.of(context)!.miniHall,
    "Parish Ground" => AppLocalizations.of(context)!.parishGround,
    "Afternoon" => AppLocalizations.of(context)!.afternoon,
    "Evening" => AppLocalizations.of(context)!.evening,
    "Full Day" => AppLocalizations.of(context)!.fullDay,
    "Family Gathering" => AppLocalizations.of(context)!.familyGathering,
    "Parish Event" => AppLocalizations.of(context)!.parishEvent2,
    "Seminar / Meeting" => AppLocalizations.of(context)!.seminarMeeting,
    _ => value,
  };
}
