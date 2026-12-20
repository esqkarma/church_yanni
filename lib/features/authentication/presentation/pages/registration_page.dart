
import 'package:church_user/core/theme/app_colors.dart';
import 'package:church_user/core/theme/app_fonts.dart';
import 'package:church_user/core/theme/app_sizes.dart';
import 'package:church_user/core/language/l10n/generated/app_localizations.dart';
import 'package:church_user/shared/widgets/app_bar/app_bar.dart';
import 'package:church_user/shared/widgets/app_textfields/app_textfields.dart';
import 'package:material_ui/material_ui.dart';

class FamilyRegistrationPage extends StatefulWidget {
  final List<String> wardOptions;
  final ValueChanged<Map<String, String>>? onSubmit;

  const FamilyRegistrationPage({
    super.key,
    this.wardOptions = const [],
    this.onSubmit,
  });

  @override
  State<FamilyRegistrationPage> createState() =>
      _FamilyRegistrationPageState();
}

class _FamilyRegistrationPageState
    extends State<FamilyRegistrationPage> {
  final TextEditingController _fullNameController =
      TextEditingController();

  final TextEditingController _mobileController =
      TextEditingController();

  final TextEditingController _houseNameController =
      TextEditingController();

  final TextEditingController _addressController =
      TextEditingController();

  final TextEditingController _familyMembersController =
      TextEditingController();

  final ValueNotifier<String?> _selectedWard = ValueNotifier(null);

  @override
  void dispose() {
    _fullNameController.dispose();
    _mobileController.dispose();
    _houseNameController.dispose();
    _addressController.dispose();
    _familyMembersController.dispose();
    _selectedWard.dispose();

    super.dispose();
  }

  void _submitRegistration() {
    final l10n = AppLocalizations.of(context)!;

    final fullName = _fullNameController.text.trim();
    final mobile = _mobileController.text.trim();
    final houseName = _houseNameController.text.trim();
    final address = _addressController.text.trim();
    final familyMembers = _familyMembersController.text.trim();
    final ward = _selectedWard.value;

    if (fullName.isEmpty ||
        mobile.isEmpty ||
        houseName.isEmpty ||
        address.isEmpty ||
        familyMembers.isEmpty ||
        ward == null) {
      _showMessage(l10n.requiredFields);
      return;
    }

    final registrationData = <String, String>{
      'full_name': fullName,
      'mobile_number': mobile,
      'house_name': houseName,
      'ward': ward,
      'address': address,
      'family_members': familyMembers,
    };

    widget.onSubmit?.call(registrationData);
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: AppColors.white,

      appBar: AppAppBar(
        title: l10n.familyRegistration,
        showBackButton: false,
        backgroundColor: AppColors.white,
   
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: AppSizes.paddingMD,
            vertical: AppSizes.paddingSM,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
            

              SizedBox(height: AppSizes.paddingSM),

              // Section heading
              Text(
                l10n.newMemberRegistration,
                style: AppFonts.title.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w700,
                ),
              ),

              SizedBox(height: AppSizes.paddingMD),

              // Pending message
              Text(
                l10n.pendingVerification,
                style: AppFonts.caption.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),

              SizedBox(height: AppSizes.paddingMD),

              // Full name
              AppTextField(
                label: l10n.fullName,
                hint: l10n.enterFullName,
                controller: _fullNameController,
                keyboardType: TextInputType.name,
              ),

              SizedBox(height: AppSizes.paddingMD),

              // Mobile number
              AppTextField(
                label: l10n.mobileNumber,
                hint: l10n.registeredMobile,
                controller: _mobileController,
                keyboardType: TextInputType.phone,
              ),

              SizedBox(height: AppSizes.paddingMD),

              // House name
              AppTextField(
                label: l10n.houseName,
                hint: l10n.enterHouseName,
                controller: _houseNameController,
              ),

              SizedBox(height: AppSizes.paddingMD),

              // Ward / Unit
              _buildWardDropdown(),

              SizedBox(height: AppSizes.paddingMD),

              // Address
              AppTextField(
                label: l10n.address,
                hint: l10n.currentAddress,
                controller: _addressController,
                keyboardType: TextInputType.streetAddress,
              ),

              SizedBox(height: AppSizes.paddingMD),

              // Family members
              AppTextField(
                label: l10n.familyMembers,
                hint: l10n.familyMembersHint,
                controller: _familyMembersController,
              ),

              SizedBox(height: AppSizes.paddingLG),

              // Submit button
              SizedBox(
                height: AppSizes.buttonHeight * 0.9,
                child: ElevatedButton(
                  onPressed: _submitRegistration,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: AppColors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        AppSizes.radiusMD,
                      ),
                    ),
                  ),
                  child: Text(
                    l10n.submitRegistration,
                    style: AppFonts.button.copyWith(
                      fontSize: AppSizes.fontSM,
                    ),
                  ),
                ),
              ),

              SizedBox(height: AppSizes.paddingMD),
            ],
          ),
        ),
      ),
    );
  }

  // Ward / Unit dropdown
  Widget _buildWardDropdown() {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l10n.wardUnit,
          style: AppFonts.caption.copyWith(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),

        SizedBox(height: AppSizes.paddingXS),

        SizedBox(
          height: AppSizes.textFieldHeight * 0.9,
          child: ValueListenableBuilder<String?>(
            valueListenable: _selectedWard,
            builder: (context, selectedWard, child) {
              return DropdownButtonFormField<String>(
                initialValue: selectedWard,
                isExpanded: true,
                icon: Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: AppColors.textPrimary,
                ),
                hint: Text(
                  l10n.selectWard,
                  style: AppFonts.caption.copyWith(
                    color: AppColors.textLight,
                  ),
                ),
                style: AppFonts.body.copyWith(
                  color: AppColors.textPrimary,
                ),
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: AppSizes.paddingMD,
                    vertical: AppSizes.paddingSM,
                  ),
                  filled: true,
                  fillColor: AppColors.white,
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(
                      AppSizes.radiusMD,
                    ),
                    borderSide: const BorderSide(
                      color: AppColors.border,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(
                      AppSizes.radiusMD,
                    ),
                    borderSide: const BorderSide(
                      color: AppColors.primary,
                      width: 1.5,
                    ),
                  ),
                ),
                items: widget.wardOptions.map((ward) {
                  return DropdownMenuItem<String>(
                    value: ward,
                    child: Text(ward),
                  );
                }).toList(),
                onChanged: widget.wardOptions.isEmpty
                    ? null
                    : (value) {
                        _selectedWard.value = value;
                      },
              );
            },
          ),
        ),
      ],
    );
  }
}
