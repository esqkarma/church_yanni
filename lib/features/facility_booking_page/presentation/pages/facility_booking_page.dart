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
                  'Facility Booking',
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

  // Header
  Widget _buildHeader() {
    return Text(
      'Booking request',
      style: AppFonts.heading3,
    );
  }

  // Booking Date Field
  Widget _buildBookingDateField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel('Booking date'),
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
                        ? 'dd - mm - yyyy'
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
        _buildLabel('Facility / item'),
        _buildDropdown(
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
        _buildLabel('Time slot'),
        _buildDropdown(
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
        _buildLabel('Event purpose'),
        _buildDropdown(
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
        _buildLabel('Expected attendance'),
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
              hintText: 'Number of guests',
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
              Text(
                'Calculated rent',
                style: AppFonts.bodySecondary,
              ),
              Text(
                '₹5,000',
                style: AppFonts.body.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          SizedBox(height: AppSizes.marginSM),
          _buildDivider(),
          SizedBox(height: AppSizes.marginSM),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Refundable security deposit',
                style: AppFonts.bodySecondary,
              ),
              Text(
                '₹2,000',
                style: AppFonts.body.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Reusable Label
  Widget _buildLabel(String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: AppSizes.paddingSM),
      child: Text(
        text,
        style: AppFonts.body.copyWith(
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  // Reusable Dropdown
  Widget _buildDropdown({
    required String? value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSizes.paddingMD,
      ),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppSizes.radiusMD),
        border: Border.all(color: AppColors.border),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          icon: Icon(
            Icons.keyboard_arrow_down_rounded,
            color: AppColors.textPrimary,
            size: AppSizes.iconMD,
          ),
          style: AppFonts.body,
          dropdownColor: AppColors.white,
          borderRadius: BorderRadius.circular(AppSizes.radiusMD),
          items: items.map((String item) {
            return DropdownMenuItem<String>(
              value: item,
              child: Text(
                item,
                style: AppFonts.body,
              ),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  // Divider
  Widget _buildDivider() {
    return Divider(
      color: AppColors.divider,
      thickness: 1,
      height: 1,
    );
  }

  // Continue Button
  Widget _buildContinueButton() {
    return SizedBox(
      width: double.infinity,
      height: AppSizes.buttonHeight,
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
          'continue',
          style: AppFonts.button,
        ),
      ),
    );
  }
}