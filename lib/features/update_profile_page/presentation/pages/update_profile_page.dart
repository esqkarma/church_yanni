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
          'Update profile details',
          style: AppFonts.heading2,
        ),
        SizedBox(height: AppSizes.marginSM),
        Text(
          'Critical changes such as name, date of birth and sacramental dates require office approval.',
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
        _buildLabel('Mobile number'),
        _buildTextField(
          controller: _mobileController,
          hintText: 'New mobile number',
          keyboardType: TextInputType.phone,
        ),
        SizedBox(height: AppSizes.marginMD),
        
        _buildLabel('Email address'),
        _buildTextField(
          controller: _emailController,
          hintText: 'New email',
          keyboardType: TextInputType.emailAddress,
        ),
        SizedBox(height: AppSizes.marginMD),
        
        _buildLabel('Current residential address'),
        _buildTextField(
          controller: _addressController,
          hintText: 'Enter address',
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
  Widget _buildLabel(String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: AppSizes.paddingSM),
      child: Text(
        text,
        style: AppFonts.title.copyWith(
          fontSize: AppSizes.fontMD,
        ),
      ),
    );
  }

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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Profile photo',
                  style: AppFonts.title.copyWith(
                    fontSize: AppSizes.fontMD,
                  ),
                ),
                SizedBox(height: AppSizes.marginXS),
                Text(
                  'Upload a new profile photo',
                  style: AppFonts.caption,
                ),
              ],
            ),
          ),
          SizedBox(width: AppSizes.marginSM),
          TextButton(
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
              'Upload',
              style: AppFonts.title.copyWith(
                color: AppColors.primary,
                fontSize: AppSizes.fontMD,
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
        _buildLabel('Change type'),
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
              value: _selectedChangeType,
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
                'Contact / address update',
                'Name change',
                'Date of birth update',
                'Sacramental date update',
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
                  _selectedChangeType = newValue;
                });
              },
            ),
          ),
        ),
      ],
    );
  }

  // Submit Button
  Widget _buildSubmitButton() {
    return SizedBox(
      width: double.infinity,
      height: AppSizes.buttonHeight,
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
          'Submit Update Request',
          style: AppFonts.button,
        ),
      ),
    );
  }
}