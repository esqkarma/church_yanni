import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../../../core/theme/app_sizes.dart';

class HolyMassIntentionPage extends StatefulWidget {
  const HolyMassIntentionPage({super.key});

  @override
  State<HolyMassIntentionPage> createState() => _HolyMassIntentionPageState();
}

class _HolyMassIntentionPageState extends State<HolyMassIntentionPage> {
  final TextEditingController _namesController = TextEditingController();
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _additionalOfferingController =
      TextEditingController();

  String? _selectedIntentionType = 'Thanksgiving';
  String? _selectedMassTime = 'Morning Mass · 6:30 AM';

  @override
  void dispose() {
    _namesController.dispose();
    _dateController.dispose();
    _additionalOfferingController.dispose();
    super.dispose();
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
              SizedBox(height: AppSizes.marginLG),
              _buildIntentionTypeDropdown(),
              SizedBox(height: AppSizes.marginMD),
              _buildNamesField(),
              SizedBox(height: AppSizes.marginMD),
              _buildPreferredDateField(),
              SizedBox(height: AppSizes.marginMD),
              _buildPreferredMassTimeDropdown(),
              SizedBox(height: AppSizes.marginMD),
              _buildStandardOfferingCard(),
              SizedBox(height: AppSizes.marginMD),
              _buildAdditionalOfferingField(),
              SizedBox(height: AppSizes.marginLG),
              _buildSubmitButton(),
              SizedBox(height: AppSizes.marginMD),
            ],
          ),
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
          'Holy Mass intention',
          style: AppFonts.heading3,
        ),
        SizedBox(height: AppSizes.marginXS),
        Text(
          'Kurubana Sahayam · Request a Mass intention.',
          style: AppFonts.bodySecondary,
        ),
      ],
    );
  }

  // Intention Type Dropdown
  Widget _buildIntentionTypeDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel('Intention type'),
        _buildDropdown(
          value: _selectedIntentionType,
          items: [
            'Thanksgiving',
            'For the deceased',
            'For healing',
            'Special intention',
          ],
          onChanged: (newValue) {
            setState(() {
              _selectedIntentionType = newValue;
            });
          },
        ),
      ],
    );
  }

  // Names Field
  Widget _buildNamesField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel('Name(s) to be remembered'),
        _buildTextField(
          controller: _namesController,
          hintText: 'Enter name(s)',
        ),
      ],
    );
  }

  // Preferred Date Field
  Widget _buildPreferredDateField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel('Preferred date'),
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

  // Preferred Mass Time Dropdown
  Widget _buildPreferredMassTimeDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel('Preferred Mass time'),
        _buildDropdown(
          value: _selectedMassTime,
          items: [
            'Morning Mass · 6:30 AM',
            'Evening Mass · 6:00 PM',
            'Sunday Mass · 8:00 AM',
          ],
          onChanged: (newValue) {
            setState(() {
              _selectedMassTime = newValue;
            });
          },
        ),
      ],
    );
  }

  // Standard Parish Offering Card
  Widget _buildStandardOfferingCard() {
    return Container(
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
                  'Standard parish offering',
                  style: AppFonts.body.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: AppSizes.marginXS),
                Text(
                  'Amount displayed by parish',
                  style: AppFonts.caption,
                ),
              ],
            ),
          ),
          SizedBox(width: AppSizes.marginSM),
          Text(
            '₹500',
            style: AppFonts.heading3,
          ),
        ],
      ),
    );
  }

  // Additional Offering Field
  Widget _buildAdditionalOfferingField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel('Additional offering (optional)'),
        _buildTextField(
          controller: _additionalOfferingController,
          hintText: 'Enter amount',
          keyboardType: TextInputType.number,
        ),
      ],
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

  // Reusable Text Field
  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppSizes.radiusMD),
        border: Border.all(color: AppColors.border),
      ),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        style: AppFonts.body,
        decoration: InputDecoration(
          hintText: hintText,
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

  // Submit Button
  Widget _buildSubmitButton() {
    return SizedBox(
      width: double.infinity,
      height: AppSizes.buttonHeight,
      child: ElevatedButton(
        onPressed: () {
          // TODO: Continue to offering & submit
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
          'Continue to Offering & Submit',
          style: AppFonts.button,
        ),
      ),
    );
  }
}