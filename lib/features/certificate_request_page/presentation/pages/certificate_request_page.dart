import 'package:church_user/core/app_routers/app_routes_constants.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../../../core/theme/app_sizes.dart';

class CertificateRequestPage extends StatefulWidget {
  const CertificateRequestPage({super.key});

  @override
  State<CertificateRequestPage> createState() =>
      _CertificateRequestPageState();
}

class _CertificateRequestPageState extends State<CertificateRequestPage> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _purposeController = TextEditingController();
  final TextEditingController _additionalDetailsController =
      TextEditingController();

  String? _selectedCertificateType = 'Baptism Certificate';
  String? _selectedDeliveryPreference = 'Digital PDF download';

  @override
  void dispose() {
    _nameController.dispose();
    _purposeController.dispose();
    _additionalDetailsController.dispose();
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
                    _buildCertificateTypeDropdown(),
                    SizedBox(height: AppSizes.marginMD),
                    _buildNameField(),
                    SizedBox(height: AppSizes.marginMD),
                    _buildPurposeField(),
                    SizedBox(height: AppSizes.marginMD),
                    _buildDeliveryPreferenceDropdown(),
                    SizedBox(height: AppSizes.marginMD),
                    _buildAdditionalDetailsField(),
                    SizedBox(height: AppSizes.marginLG),
                    _buildSubmitButton(),
                    SizedBox(height: AppSizes.marginMD),
                    _buildFooterNote(),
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
                  'Certificate Request',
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
              context.push(AppRoutesConstants.myCertificatesPage);
            },
            child: Container(
              padding: EdgeInsets.all(AppSizes.paddingSM),
              decoration: BoxDecoration(
                color: AppColors.background,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.history,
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
      'Apply for a certificate',
      style: AppFonts.heading3,
    );
  }

  // Certificate Type Dropdown
  Widget _buildCertificateTypeDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel('Certificate type'),
        _buildDropdown(
          value: _selectedCertificateType,
          items: [
            'Baptism Certificate',
            'First Holy Communion Certificate',
            'Confirmation Certificate',
            'Marriage Certificate',
          ],
          onChanged: (newValue) {
            setState(() {
              _selectedCertificateType = newValue;
            });
          },
        ),
      ],
    );
  }

  // Person Name Field
  Widget _buildNameField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel('Person name'),
        _buildTextField(
          controller: _nameController,
          hintText: 'Full name',
        ),
      ],
    );
  }

  // Purpose Field
  Widget _buildPurposeField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel('Purpose'),
        _buildTextField(
          controller: _purposeController,
          hintText: 'Marriage preparation, Passport / Visa, School admission',
        ),
      ],
    );
  }

  // Delivery Preference Dropdown
  Widget _buildDeliveryPreferenceDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel('Delivery preference'),
        _buildDropdown(
          value: _selectedDeliveryPreference,
          items: [
            'Digital PDF download',
            'Physical copy from parish office',
          ],
          onChanged: (newValue) {
            setState(() {
              _selectedDeliveryPreference = newValue;
            });
          },
        ),
      ],
    );
  }

  // Additional Details Field
  Widget _buildAdditionalDetailsField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel('Additional details'),
        _buildTextField(
          controller: _additionalDetailsController,
          hintText: 'Optional information',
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
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppSizes.radiusMD),
        border: Border.all(color: AppColors.border),
      ),
      child: TextField(
        controller: controller,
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
          // TODO: Submit certificate application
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
          'Submit Certificate Application',
          style: AppFonts.button,
        ),
      ),
    );
  }

  // Footer Note
  Widget _buildFooterNote() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppSizes.paddingMD),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppSizes.radiusMD),
        border: Border.all(color: AppColors.border),
      ),
      child: Text(
        'Approved and digitally signed certificates will be notified and available for download.',
        style: AppFonts.caption,
      ),
    );
  }
}