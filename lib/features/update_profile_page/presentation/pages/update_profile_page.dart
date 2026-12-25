import 'package:church_user/shared/widgets/app_textfields/app_dropdown.dart';
import 'package:church_user/shared/widgets/app_textfields/app_field_label.dart';
import 'package:church_user/core/language/l10n/generated/app_localizations.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../../../core/theme/app_sizes.dart';

class UpdateProfilePage extends StatefulWidget {
  const UpdateProfilePage({super.key});

  @override
  State<UpdateProfilePage> createState() => _UpdateProfilePageState();
}

class _UpdateProfilePageState extends State<UpdateProfilePage> {
  // Controllers for form fields
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();

  // Sample dropdown state
  String? _selectedChangeType = 'Contact / address update';

  @override
  void dispose() {
    _mobileController.dispose();
    _emailController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
  
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: AppSizes.paddingMD,
            vertical: AppSizes.paddingSM,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              SizedBox(height: AppSizes.marginLG),
              _buildFormFields(),
              SizedBox(height: AppSizes.marginLG),
              _buildProfilePhotoSection(),
              SizedBox(height: AppSizes.marginLG),
              _buildChangeTypeDropdown(),
              SizedBox(height: AppSizes.marginXL),
              _buildSubmitButton(),
              SizedBox(height: AppSizes.marginLG),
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
          AppLocalizations.of(context)!.updateProfileDetails,
          style: AppFonts.heading2,
        ),
        SizedBox(height: AppSizes.marginSM),
        Text(
          AppLocalizations.of(context)!.criticalChangesSuchAsNameDateOfBirthAndSacramentalDatesRequire,
          style: AppFonts.bodySecondary,
        ),
      ],
    );
  }

  // Form Fields
  Widget _buildFormFields() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppFieldLabel(AppLocalizations.of(context)!.mobileNumber),
        _buildTextField(
          controller: _mobileController,
          hintText: AppLocalizations.of(context)!.newMobileNumber,
          keyboardType: TextInputType.phone,
        ),
        SizedBox(height: AppSizes.marginMD),
        
        AppFieldLabel(AppLocalizations.of(context)!.emailAddress),
        _buildTextField(
          controller: _emailController,
          hintText: AppLocalizations.of(context)!.newEmail,
          keyboardType: TextInputType.emailAddress,
        ),
        SizedBox(height: AppSizes.marginMD),
        
        AppFieldLabel(AppLocalizations.of(context)!.currentAddress),
        _buildTextField(
          controller: _addressController,
          hintText: AppLocalizations.of(context)!.enterAddress,
          maxLines: 2,
        ),
      ],
    );
  }

  // Reusable Text Field Widget
  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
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
        maxLines: maxLines,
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

  // Reusable Label Widget
  // Profile Photo Section
  Widget _buildProfilePhotoSection() {
    return Container(
      padding: EdgeInsets.all(AppSizes.paddingMD),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppSizes.radiusLG),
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
                  AppLocalizations.of(context)!.profilePhoto,
                  style: AppFonts.title.copyWith(
                    fontSize: AppSizes.fontMD,
                  ),
                ),
                SizedBox(height: AppSizes.marginXS),
                Text(
                  AppLocalizations.of(context)!.uploadANewProfilePhoto,
                  style: AppFonts.caption,
                ),
              ],
            ),
          ),
          SizedBox(width: AppSizes.marginSM),
          Flexible(
            child: TextButton(
              onPressed: () {
                // TODO: Handle profile photo upload
              },
              style: TextButton.styleFrom(
                backgroundColor: AppColors.background,
                padding: EdgeInsets.symmetric(
                  horizontal: AppSizes.paddingMD,
                  vertical: AppSizes.paddingSM,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppSizes.radiusMD),
                ),
              ),
              child: Text(
                AppLocalizations.of(context)!.upload,
                style: AppFonts.title.copyWith(
                  color: AppColors.primary,
                  fontSize: AppSizes.fontMD,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Dropdown Section
  Widget _buildChangeTypeDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppFieldLabel(AppLocalizations.of(context)!.changeType),
        AppDropdown(
          value: _selectedChangeType,
          optionLabel: _optionLabel,
          items: [
            'Contact / address update',
            'Name change',
            'Date of birth update',
            'Sacramental date update',
          ],
          onChanged: (newValue) {
            setState(() {
              _selectedChangeType = newValue;
            });
          },
        ),
      ],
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
          // TODO: Handle form submission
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
          AppLocalizations.of(context)!.submitUpdateRequest,
          style: AppFonts.button,
        ),
      ),
    );
  }

  String _optionLabel(String value) => switch (value) {
    "Contact / address update" => AppLocalizations.of(context)!.contactAddressUpdate,
    "Name change" => AppLocalizations.of(context)!.nameChange,
    "Date of birth update" => AppLocalizations.of(context)!.dateOfBirthUpdate,
    "Sacramental date update" => AppLocalizations.of(context)!.sacramentalDateUpdate,
    _ => value,
  };
}
