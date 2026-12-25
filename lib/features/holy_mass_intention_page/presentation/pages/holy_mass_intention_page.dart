import 'package:church_user/shared/widgets/app_textfields/app_dropdown.dart';
import 'package:church_user/shared/widgets/app_textfields/app_field_label.dart';
import 'package:church_user/core/language/l10n/generated/app_localizations.dart';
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
          AppLocalizations.of(context)!.holyMassIntention,
          style: AppFonts.heading3,
        ),
        SizedBox(height: AppSizes.marginXS),
        Text(
          AppLocalizations.of(context)!.kurubanaSahayamRequestAMassIntention,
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
        AppFieldLabel(AppLocalizations.of(context)!.intentionType),
        AppDropdown(
          optionLabel: _optionLabel,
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
        AppFieldLabel(AppLocalizations.of(context)!.nameSToBeRemembered),
        _buildTextField(
          controller: _namesController,
          hintText: AppLocalizations.of(context)!.enterNameS,
        ),
      ],
    );
  }

  // Preferred Date Field
  Widget _buildPreferredDateField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppFieldLabel(AppLocalizations.of(context)!.preferredDate),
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

  // Preferred Mass Time Dropdown
  Widget _buildPreferredMassTimeDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppFieldLabel(AppLocalizations.of(context)!.preferredMassTime),
        AppDropdown(
          optionLabel: _optionLabel,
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
                flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppLocalizations.of(context)!.standardParishOffering,
                  style: AppFonts.body.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: AppSizes.marginXS),
                Text(
                  AppLocalizations.of(context)!.amountDisplayedByParish,
                  style: AppFonts.caption,
                ),
              ],
            ),
          ),
          SizedBox(width: AppSizes.marginSM),
          Flexible(
            child: Text(
              '₹500',
              style: AppFonts.heading3,
            ),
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
        AppFieldLabel(AppLocalizations.of(context)!.additionalOfferingOptional),
        _buildTextField(
          controller: _additionalOfferingController,
          hintText: AppLocalizations.of(context)!.enterAmount,
          keyboardType: TextInputType.number,
        ),
      ],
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

  // Submit Button
  Widget _buildSubmitButton() {
    return ConstrainedBox(
      constraints: BoxConstraints(
        minWidth: double.infinity,
        minHeight: AppSizes.buttonHeight,
      ),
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
          AppLocalizations.of(context)!.continueToOfferingSubmit,
          style: AppFonts.button,
        ),
      ),
    );
  }

  String _optionLabel(String value) => switch (value) {
    "Thanksgiving" => AppLocalizations.of(context)!.thanksgiving,
    "Morning Mass · 6:30 AM" => AppLocalizations.of(context)!.morningMass630Am,
    "For the deceased" => AppLocalizations.of(context)!.forTheDeceased,
    "For healing" => AppLocalizations.of(context)!.forHealing,
    "Special intention" => AppLocalizations.of(context)!.specialIntention,
    "Evening Mass · 6:00 PM" => AppLocalizations.of(context)!.eveningMass600Pm,
    "Sunday Mass · 8:00 AM" => AppLocalizations.of(context)!.sundayMass800Am,
    _ => value,
  };
}
