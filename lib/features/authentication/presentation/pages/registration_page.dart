import 'package:church_user/shared/widgets/app_snackbar/app_snack_bar.dart';
import 'package:church_user/features/authentication/presentation/pages/widgets/auth_illustration.dart';
import 'package:church_user/core/theme/app_colors.dart';
import 'package:church_user/core/theme/app_fonts.dart';
import 'package:church_user/core/theme/app_sizes.dart';
import 'package:church_user/core/language/l10n/generated/app_localizations.dart';
import 'package:church_user/shared/widgets/app_bar/app_bar.dart';
import 'package:church_user/shared/widgets/app_textfields/app_textfields.dart';
import 'package:material_ui/material_ui.dart';

class FamilyRegistrationPage extends StatefulWidget {
  static const _defaultWardOptions = ['ward 1'];

  final List<String> wardOptions;
  final ValueChanged<Map<String, dynamic>>? onSubmit;

  const FamilyRegistrationPage({
    super.key,
    this.wardOptions = _defaultWardOptions,
    this.onSubmit,
  });

  @override
  State<FamilyRegistrationPage> createState() => _FamilyRegistrationPageState();
}

class _FamilyRegistrationPageState extends State<FamilyRegistrationPage> {
  // PAGE CONTROLLER
  final PageController _pageController = PageController();

  final ValueNotifier<int> _currentStep = ValueNotifier(0);

  // PERSONAL DETAILS
  final TextEditingController _fullNameController = TextEditingController();

  final TextEditingController _mobileController = TextEditingController();

  // ADDRESS DETAILS
  final TextEditingController _houseNameController = TextEditingController();

  final TextEditingController _addressController = TextEditingController();

  final ValueNotifier<String?> _selectedWard = ValueNotifier(null);

  // FAMILY DETAILS
  final TextEditingController _memberNameController = TextEditingController();

  final ValueNotifier<String?> _selectedGender = ValueNotifier(null);

  final ValueNotifier<String?> _selectedRelation = ValueNotifier(null);

  final ValueNotifier<List<Map<String, String>>> _familyMembers = ValueNotifier(
    [],
  );

  final List<String> _genderOptions = ['Male', 'Female', 'Other'];

  final List<String> _relationOptions = [
    'Father',
    'Mother',
    'Husband',
    'Wife',
    'Son',
    'Daughter',
    'Brother',
    'Sister',
    'Other',
  ];

  @override
  void dispose() {
    _pageController.dispose();
    _currentStep.dispose();

    _fullNameController.dispose();
    _mobileController.dispose();
    _houseNameController.dispose();
    _addressController.dispose();
    _memberNameController.dispose();

    _selectedWard.dispose();
    _selectedGender.dispose();
    _selectedRelation.dispose();
    _familyMembers.dispose();

    super.dispose();
  }

  // NEXT PAGE
  Future<void> _nextPage() async {
    if (!_validateStep()) return;

    FocusScope.of(context).unfocus();

    if (_currentStep.value < 2) {
      await _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _submitRegistration();
    }
  }

  // PREVIOUS PAGE
  Future<void> _previousPage() async {
    FocusScope.of(context).unfocus();

    if (_currentStep.value > 0) {
      await _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  // VALIDATION
  bool _validateStep() {
    final l10n = AppLocalizations.of(context)!;

    switch (_currentStep.value) {
      case 0:
        if (_fullNameController.text.trim().isEmpty ||
            _mobileController.text.trim().isEmpty) {
          AppSnackBar.error(context, l10n.requiredFields);
          return false;
        }

        return true;

      case 1:
        if (_houseNameController.text.trim().isEmpty ||
            _addressController.text.trim().isEmpty ||
            _selectedWard.value == null) {
          AppSnackBar.error(context, l10n.requiredFields);
          return false;
        }

        return true;

      case 2:
        final hasDraft =
            _memberNameController.text.trim().isNotEmpty ||
            _selectedGender.value != null ||
            _selectedRelation.value != null;

        if (hasDraft) {
          return _addFamilyMember();
        }

        return true;

      default:
        return false;
    }
  }

  // ADD FAMILY MEMBER
  bool _addFamilyMember() {
    final l10n = AppLocalizations.of(context)!;

    final name = _memberNameController.text.trim();
    final gender = _selectedGender.value;
    final relation = _selectedRelation.value;

    if (name.isEmpty || gender == null || relation == null) {
      AppSnackBar.error(context, l10n.requiredFields);
      return false;
    }

    final member = <String, String>{
      'name': name,
      'gender': gender,
      'relation': relation,
    };

    _familyMembers.value = [..._familyMembers.value, member];

    _memberNameController.clear();
    _selectedGender.value = null;
    _selectedRelation.value = null;

    FocusScope.of(context).unfocus();

    return true;
  }

  // REMOVE FAMILY MEMBER
  void _removeFamilyMember(int index) {
    final members = [..._familyMembers.value];

    members.removeAt(index);

    _familyMembers.value = members;
  }

  // SUBMIT REGISTRATION
  void _submitRegistration() {
    final registrationData = <String, dynamic>{
      'full_name': _fullNameController.text.trim(),
      'mobile_number': _mobileController.text.trim(),
      'house_name': _houseNameController.text.trim(),
      'ward': _selectedWard.value,
      'address': _addressController.text.trim(),
      'family_members': _familyMembers.value
          .map((member) => Map<String, String>.of(member))
          .toList(),
    };

    widget.onSubmit?.call(registrationData);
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
        child: Column(
          children: [
            // STEP INDICATOR
            _buildStepIndicator(),

            // REGISTRATION PAGES
            Expanded(
              child: PageView(
                controller: _pageController,

                // Disable manual swiping to enforce validation
                physics: const NeverScrollableScrollPhysics(),

                onPageChanged: (index) {
                  _currentStep.value = index;
                },

                children: [
                  _buildPersonalDetailsPage(),
                  _buildAddressDetailsPage(),
                  _buildFamilyMembersPage(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // STEP 1: PERSONAL DETAILS
  Widget _buildPersonalDetailsPage() {
    final l10n = AppLocalizations.of(context)!;

    return _buildPageLayout(
      title: AppLocalizations.of(context)!.personalDetails,
      description: AppLocalizations.of(context)!.enterYourPersonalInformation,
      topContent: const AuthIllustration(AuthIllustration.family),
      children: [
        AppTextField(
          label: l10n.fullName,
          hint: l10n.enterFullName,
          controller: _fullNameController,
          keyboardType: TextInputType.name,
        ),

        SizedBox(height: AppSizes.paddingMD),

        AppTextField(
          label: l10n.mobileNumber,
          hint: l10n.registeredMobile,
          controller: _mobileController,
          keyboardType: TextInputType.phone,
        ),
      ],
    );
  }

  // STEP 2: ADDRESS DETAILS
  Widget _buildAddressDetailsPage() {
    final l10n = AppLocalizations.of(context)!;

    return _buildPageLayout(
      title: AppLocalizations.of(context)!.addAddressDetails,
      description: AppLocalizations.of(context)!
          .provideYourResidentialInformation,
      topContent: const AuthIllustration(AuthIllustration.house),
      children: [
        AppTextField(
          label: l10n.houseName,
          hint: l10n.enterHouseName,
          controller: _houseNameController,
        ),

        SizedBox(height: AppSizes.paddingMD),

        _buildDropdown(
          label: l10n.wardUnit,
          hint: l10n.selectWard,
          notifier: _selectedWard,
          options: widget.wardOptions,
          optionLabel:
              identical(
                widget.wardOptions,
                FamilyRegistrationPage._defaultWardOptions,
              )
              ? (_) => AppLocalizations.of(context)!.ward1
              : null,
        ),

        SizedBox(height: AppSizes.paddingMD),

        AppTextField(
          label: l10n.address,
          hint: l10n.currentAddress,
          controller: _addressController,
          keyboardType: TextInputType.streetAddress,
        ),
      ],
    );
  }

  // STEP 3: FAMILY MEMBERS
  Widget _buildFamilyMembersPage() {
    return _buildPageLayout(
      title: AppLocalizations.of(context)!.addFamilyMembers,
      description: AppLocalizations.of(context)!.registerTheMembersOfYourFamily,

      // FAMILY PREVIEW BELOW THE HEADING
      topContent: _buildFamilyPreview(),

      children: [
        AppTextField(
          label: AppLocalizations.of(context)!.familyMember,
          hint: AppLocalizations.of(context)!.enterMemberName,
          controller: _memberNameController,
          keyboardType: TextInputType.name,
        ),

        SizedBox(height: AppSizes.paddingMD),

        _buildDropdown(
          label: AppLocalizations.of(context)!.gender,
          hint: AppLocalizations.of(context)!.selectGender,
          notifier: _selectedGender,
          options: _genderOptions,
          optionLabel: _optionLabel,
        ),

        SizedBox(height: AppSizes.paddingMD),

        _buildDropdown(
          label: AppLocalizations.of(context)!.relationship,
          hint: AppLocalizations.of(context)!.selectRelationship,
          notifier: _selectedRelation,
          options: _relationOptions,
          optionLabel: _optionLabel,
        ),

        SizedBox(height: AppSizes.paddingMD),

        Align(
          alignment: Alignment.centerRight,
          child: TextButton.icon(
            onPressed: () => _addFamilyMember(),
            icon: Icon(
              Icons.person_add_alt_1_rounded,
              color: AppColors.primary,
              size: AppSizes.iconSM,
            ),
            label: Text(
              AppLocalizations.of(context)!.addMember,
              style: AppFonts.button.copyWith(color: AppColors.primary),
            ),
          ),
        ),
      ],
    );
  }

  // COMMON PAGE LAYOUT
  Widget _buildPageLayout({
    required String title,
    required String description,
    required List<Widget> children,
    Widget? topContent,
  }) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,

          padding: EdgeInsets.symmetric(horizontal: AppSizes.paddingMD),

          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [
                // TOP SECTION
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: AppSizes.paddingXL),

                    Text(
                      title,
                      style: AppFonts.title.copyWith(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),

                    SizedBox(height: AppSizes.paddingXS),

                    Text(
                      description,
                      style: AppFonts.body.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),

                    if (topContent != null) ...[
                      SizedBox(height: AppSizes.paddingLG),
                      topContent,
                    ],

                    SizedBox(height: AppSizes.paddingLG),
                  ],
                ),

                // INPUT FIELDS AT THE BOTTOM
                Padding(
                  padding: EdgeInsets.only(bottom: AppSizes.paddingLG),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      ...children,
                      SizedBox(height: AppSizes.marginMD),
                      _buildNavigationButtons(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // STEP PROGRESS INDICATOR
  Widget _buildStepIndicator() {
    return ValueListenableBuilder<int>(
      valueListenable: _currentStep,
      builder: (context, currentStep, child) {
        return Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppSizes.paddingMD,
            vertical: AppSizes.paddingSM,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppLocalizations.of(context)!.registrationStep(currentStep + 1),
                style: AppFonts.caption.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),

              SizedBox(height: AppSizes.paddingSM),

              Row(
                children: List.generate(3, (index) {
                  return Expanded(
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 250),

                      height: AppSizes.marginXS,

                      margin: EdgeInsets.only(
                        right: index == 2 ? 0 : AppSizes.paddingXS,
                      ),

                      decoration: BoxDecoration(
                        color: index <= currentStep
                            ? AppColors.primary
                            : AppColors.border,

                        borderRadius: BorderRadius.circular(AppSizes.radiusSM),
                      ),
                    ),
                  );
                }),
              ),
            ],
          ),
        );
      },
    );
  }

  // FAMILY MEMBERS PREVIEW
  Widget _buildFamilyPreview() {
    return ValueListenableBuilder<List<Map<String, String>>>(
      valueListenable: _familyMembers,
      builder: (context, members, child) {
        return Container(
          width: double.infinity,

          padding: EdgeInsets.all(AppSizes.paddingMD),

          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.04),

            borderRadius: BorderRadius.circular(AppSizes.radiusLG),

            border: Border.all(color: AppColors.border),
          ),

          child: Column(
            children: [
              // PRIMARY FAMILY MEMBER
              ValueListenableBuilder<TextEditingValue>(
                valueListenable: _fullNameController,
                builder: (context, value, child) {
                  return _buildMemberAvatar(
                    name: value.text.trim().isEmpty
                        ? AppLocalizations.of(context)!.you
                        : value.text.trim(),
                    relation: AppLocalizations.of(context)!.primaryMember,
                  );
                },
              ),

              if (members.isNotEmpty) ...[
                Container(
                  width: 1,
                  height: AppSizes.marginLG,
                  color: AppColors.primary.withValues(alpha: 0.4),
                ),

                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: AppSizes.paddingMD,
                  runSpacing: AppSizes.paddingMD,
                  children: List.generate(members.length, (index) {
                    final member = members[index];

                    return _buildMemberAvatar(
                      name: member['name']!,
                      relation: _optionLabel(member['relation']!),
                      portrait: _memberPortrait(member),
                      onRemove: () => _removeFamilyMember(index),
                    );
                  }),
                ),
              ],

              SizedBox(height: AppSizes.paddingMD),

              Text(
                AppLocalizations.of(context)!
                    .familyMemberCount(members.length + 1),
                style: AppFonts.caption.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // FAMILY MEMBER AVATAR
  Widget _buildMemberAvatar({
    required String name,
    required String relation,
    String portrait = AuthIllustration.family,
    VoidCallback? onRemove,
  }) {
    return SizedBox(
      width: AppSizes.memberTileWidth,

      child: Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              CircleAvatar(
                radius: AppSizes.avatarSize / 2,
                foregroundImage: AssetImage(portrait),
                backgroundColor: AppColors.primary.withValues(alpha: 0.1),

                child: Icon(
                  Icons.person_rounded,
                  color: AppColors.primary,
                  size: AppSizes.iconLG,
                ),
              ),

              if (onRemove != null)
                Positioned(
                  top: -AppSizes.marginXS,
                  right: -AppSizes.marginXS,
                  child: GestureDetector(
                    onTap: onRemove,
                    child: CircleAvatar(
                      radius: AppSizes.iconMD / 2,
                      backgroundColor: AppColors.secondary,
                      child: Icon(
                        Icons.close,
                        size: AppSizes.iconSM,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
            ],
          ),

          SizedBox(height: AppSizes.paddingXS),

          Container(
            padding: EdgeInsets.symmetric(
              horizontal: AppSizes.paddingSM,
              vertical: AppSizes.paddingXS,
            ),

            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(AppSizes.radiusSM),
            ),

            child: Text(
              name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppFonts.caption.copyWith(
                color: AppColors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          SizedBox(height: AppSizes.paddingXS),

          Text(
            relation,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppFonts.caption.copyWith(color: AppColors.textSecondary),
          ),
        ],
      ),
    );
  }

  // COMMON DROPDOWN
  Widget _buildDropdown({
    String Function(String)? optionLabel,
    required String label,
    required String hint,
    required ValueNotifier<String?> notifier,
    required List<String> options,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          label,
          style: AppFonts.caption.copyWith(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),

        SizedBox(height: AppSizes.paddingXS),

        ValueListenableBuilder<String?>(
          valueListenable: notifier,
          builder: (context, selectedValue, child) {
            return DropdownButtonFormField<String>(
              key: ValueKey(selectedValue),

              initialValue: selectedValue,
              isExpanded: true,
              itemHeight: null,

              icon: Icon(
                Icons.keyboard_arrow_down_rounded,
                color: AppColors.textPrimary,
              ),

              hint: Text(
                hint,
                style: AppFonts.caption.copyWith(color: AppColors.textLight),
              ),

              style: AppFonts.body.copyWith(color: AppColors.textPrimary),

              decoration: InputDecoration(
                contentPadding: EdgeInsets.symmetric(
                  horizontal: AppSizes.paddingMD,
                  vertical: AppSizes.paddingSM,
                ),

                filled: true,
                fillColor: AppColors.white,

                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppSizes.radiusMD),
                  borderSide: const BorderSide(color: AppColors.border),
                ),

                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppSizes.radiusMD),
                  borderSide: const BorderSide(
                    color: AppColors.primary,
                    width: 1.5,
                  ),
                ),

                disabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppSizes.radiusMD),
                  borderSide: const BorderSide(color: AppColors.border),
                ),
              ),

              items: options.map((option) {
                return DropdownMenuItem<String>(
                  value: option,
                  child: Text(optionLabel?.call(option) ?? option),
                );
              }).toList(),

              onChanged: options.isEmpty
                  ? null
                  : (value) {
                      notifier.value = value;
                    },
            );
          },
        ),
      ],
    );
  }

  // BOTTOM NAVIGATION BUTTONS
  Widget _buildNavigationButtons() {
    return ValueListenableBuilder<int>(
      valueListenable: _currentStep,
      builder: (context, currentStep, child) {
        return Padding(
          padding: EdgeInsets.all(AppSizes.paddingMD),

          child: Row(
            mainAxisAlignment: currentStep == 0
                ? MainAxisAlignment.end
                : MainAxisAlignment.spaceBetween,
            children: [
              if (currentStep > 0)
                Flexible(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: AppSizes.buttonHeight,
                    ),
                    child: OutlinedButton(
                      onPressed: _previousPage,

                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.primary,

                        side: const BorderSide(color: AppColors.primary),

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            AppSizes.radiusMD,
                          ),
                        ),
                      ),

                      child: Text(
                        AppLocalizations.of(context)!.previous,

                        style: AppFonts.button.copyWith(color: AppColors.primary),
                      ),
                    ),
                  ),
                ),
              if (currentStep > 0) SizedBox(width: AppSizes.marginSM),
              Flexible(
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: AppSizes.buttonHeight),
                  child: ElevatedButton(
                    onPressed: _nextPage,

                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: AppColors.white,
                      elevation: 0,

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppSizes.radiusMD),
                      ),
                    ),

                    child: Text(
                      currentStep == 2
                          ? AppLocalizations.of(context)!.complete
                          : AppLocalizations.of(context)!.next,
                      style: AppFonts.button,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  String _memberPortrait(Map<String, String> member) {
    const folder = 'assets/avatars';
    return switch (member['relation']) {
      'Father' => '$folder/father_avatar.png',
      'Mother' => '$folder/mother_avatar.png',
      'Son' => '$folder/boy_avatar.png',
      'Daughter' => '$folder/girl_avatar.png',
      _ => switch (member['gender']) {
        'Male' => '$folder/young_male_avatar.png',
        'Female' => '$folder/young_female_avatar.png',
        _ => AuthIllustration.family,
      },
    };
  }

  String _optionLabel(String value) => switch (value) {
    "Male" => AppLocalizations.of(context)!.male,
    "Female" => AppLocalizations.of(context)!.female,
    "Other" => AppLocalizations.of(context)!.other,
    "Father" => AppLocalizations.of(context)!.father,
    "Mother" => AppLocalizations.of(context)!.mother,
    "Husband" => AppLocalizations.of(context)!.husband,
    "Wife" => AppLocalizations.of(context)!.wife,
    "Son" => AppLocalizations.of(context)!.son,
    "Daughter" => AppLocalizations.of(context)!.daughter,
    "Brother" => AppLocalizations.of(context)!.brother,
    "Sister" => AppLocalizations.of(context)!.sister,
    _ => value,
  };
}
