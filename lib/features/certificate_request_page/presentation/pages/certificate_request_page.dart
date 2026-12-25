import 'package:church_user/shared/widgets/app_textfields/app_dropdown.dart';
import 'package:church_user/shared/widgets/app_textfields/app_field_label.dart';
import 'package:church_user/shared/widgets/app_bar/app_bar.dart';
import 'package:church_user/core/language/l10n/generated/app_localizations.dart';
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
      body: SafeArea(
        child: Column(
          children: [
            AppAppBar.inline(
              title: AppLocalizations.of(context)!.certificateRequest,
              subtitle: AppLocalizations.of(context)!.stMarySParishMemberServices,
              actionIcon: Icons.history,
              onAction: () => context.push(AppRoutesConstants.myCertificatesPage),
              actionTooltip: AppLocalizations.of(context)!.myCertificates,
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

  // Header
  Widget _buildHeader() {
    return Text(
      AppLocalizations.of(context)!.applyForACertificate,
      style: AppFonts.heading3,
    );
  }

  // Certificate Type Dropdown
  Widget _buildCertificateTypeDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppFieldLabel(AppLocalizations.of(context)!.certificateType),
        AppDropdown(
          optionLabel: _optionLabel,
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
        AppFieldLabel(AppLocalizations.of(context)!.personName),
        _buildTextField(
          controller: _nameController,
          hintText: AppLocalizations.of(context)!.fullName,
        ),
      ],
    );
  }

  // Purpose Field
  Widget _buildPurposeField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppFieldLabel(AppLocalizations.of(context)!.purpose),
        _buildTextField(
          controller: _purposeController,
          hintText: AppLocalizations.of(context)!.marriagePreparationPassportVisaSchoolAdmission,
        ),
      ],
    );
  }

  // Delivery Preference Dropdown
  Widget _buildDeliveryPreferenceDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppFieldLabel(AppLocalizations.of(context)!.deliveryPreference),
        AppDropdown(
          optionLabel: _optionLabel,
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
        AppFieldLabel(AppLocalizations.of(context)!.additionalDetails),
        _buildTextField(
          controller: _additionalDetailsController,
          hintText: AppLocalizations.of(context)!.optionalInformation,
        ),
      ],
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

  // Submit Button
  Widget _buildSubmitButton() {
    return ConstrainedBox(
      constraints: BoxConstraints(
        minWidth: double.infinity,
        minHeight: AppSizes.buttonHeight,
      ),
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
          AppLocalizations.of(context)!.submitCertificateApplication,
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
        AppLocalizations.of(context)!.approvedAndDigitallySignedCertificatesWillBeNotifiedAndAvailab,
        style: AppFonts.caption,
      ),
    );
  }

  String _optionLabel(String value) => switch (value) {
    "Baptism Certificate" => AppLocalizations.of(context)!.baptismCertificate,
    "Digital PDF download" => AppLocalizations.of(context)!.digitalPdfDownload,
    "First Holy Communion Certificate" => AppLocalizations.of(context)!.firstHolyCommunionCertificate,
    "Confirmation Certificate" => AppLocalizations.of(context)!.confirmationCertificate,
    "Marriage Certificate" => AppLocalizations.of(context)!.marriageCertificate,
    "Physical copy from parish office" => AppLocalizations.of(context)!.physicalCopyFromParishOffice,
    _ => value,
  };
}
