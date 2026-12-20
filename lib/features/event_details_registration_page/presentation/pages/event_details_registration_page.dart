import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../../../core/theme/app_sizes.dart';

class EventDetailsRegistrationPage extends StatefulWidget {
  const EventDetailsRegistrationPage({super.key});

  @override
  State<EventDetailsRegistrationPage> createState() =>
      _EventDetailsRegistrationPageState();
}

class _EventDetailsRegistrationPageState
    extends State<EventDetailsRegistrationPage> {
  String? _selectedFamilyMember = 'Vipin Karma';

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
                    _buildEventBanner(),
                    SizedBox(height: AppSizes.marginMD),
                    _buildEventInfoSection(),
                    SizedBox(height: AppSizes.marginMD),
                    _buildDivider(),
                    SizedBox(height: AppSizes.marginMD),
                    _buildRegistrationNotice(),
                    SizedBox(height: AppSizes.marginSM),
                    _buildFamilyMemberDropdown(),
                    SizedBox(height: AppSizes.marginLG),
                    _buildRegisterButton(),
                    SizedBox(height: AppSizes.marginMD),
                    _buildEntryPassCard(),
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
                  'Event Details & Registration',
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

  // Event Banner
  Widget _buildEventBanner() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppSizes.paddingMD),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(AppSizes.radiusLG),
      ),
      child: Stack(
        children: [
          // Cross watermark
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
                  'PARISH EVENT',
                  style: AppFonts.caption.copyWith(
                    color: AppColors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              SizedBox(height: AppSizes.marginMD),
              Text(
                'Annual Parish Retreat',
                style: AppFonts.heading3.copyWith(
                  color: AppColors.white,
                ),
              ),
              SizedBox(height: AppSizes.marginXS),
              Text(
                'Faith, fellowship and reflection · Parish Hall',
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

  // Event Info Section
  Widget _buildEventInfoSection() {
    return Column(
      children: [
        _buildInfoRow(
          label: 'Date',
          value: '20 Dec 2026',
        ),
        SizedBox(height: AppSizes.marginSM),
        _buildDivider(),
        SizedBox(height: AppSizes.marginSM),
        _buildInfoRow(
          label: 'Time',
          value: '9:00 AM – 4:00 PM',
        ),
        SizedBox(height: AppSizes.marginSM),
        _buildDivider(),
        SizedBox(height: AppSizes.marginSM),
        _buildInfoRow(
          label: 'Venue',
          value: 'Parish Auditorium',
        ),
      ],
    );
  }

  Widget _buildInfoRow({
    required String label,
    required String value,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: AppFonts.bodySecondary,
        ),
        SizedBox(width: AppSizes.marginSM),
        Text(
          value,
          style: AppFonts.body.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  // Registration Notice
  Widget _buildRegistrationNotice() {
    return Text(
      'Register family members to generate an entry pass QR code.',
      style: AppFonts.caption,
    );
  }

  // Family Member Dropdown
  Widget _buildFamilyMemberDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Family member',
          style: AppFonts.body.copyWith(
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: AppSizes.marginSM),
        Container(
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
              value: _selectedFamilyMember,
              isExpanded: true,
              icon: Icon(
                Icons.keyboard_arrow_down_rounded,
                color: AppColors.textPrimary,
                size: AppSizes.iconMD,
              ),
              style: AppFonts.body,
              dropdownColor: AppColors.white,
              borderRadius: BorderRadius.circular(AppSizes.radiusMD),
              items: [
                'Vipin Karma',
                'Maria Thomas',
                'Joseph Mathew',
              ].map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(
                    value,
                    style: AppFonts.body,
                  ),
                );
              }).toList(),
              onChanged: (newValue) {
                setState(() {
                  _selectedFamilyMember = newValue;
                });
              },
            ),
          ),
        ),
      ],
    );
  }

  // Register Button
  Widget _buildRegisterButton() {
    return SizedBox(
      width: double.infinity,
      height: AppSizes.buttonHeight,
      child: ElevatedButton(
        onPressed: () {
          // TODO: Register for event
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
          'Register for Event',
          style: AppFonts.button,
        ),
      ),
    );
  }

  // Entry Pass Card
  Widget _buildEntryPassCard() {
    return InkWell(
      onTap: () {
        // TODO: View entry pass QR
      },
      child: Container(
        width: double.infinity,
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
                    'Your entry pass',
                    style: AppFonts.body.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: AppSizes.marginXS),
                  Text(
                    'QR pass appears after registration',
                    style: AppFonts.caption,
                  ),
                ],
              ),
            ),
            SizedBox(width: AppSizes.marginSM),
            Icon(
              Icons.qr_code_2_rounded,
              color: AppColors.textPrimary,
              size: AppSizes.iconMD,
            ),
          ],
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
}