import 'package:church_user/core/theme/app_colors.dart';
import 'package:church_user/core/theme/app_fonts.dart';
import 'package:church_user/core/theme/app_sizes.dart';
import 'package:church_user/core/language/l10n/generated/app_localizations.dart';
import 'package:church_user/shared/widgets/app_bar/app_bar.dart';
import 'package:church_user/shared/widgets/app_textfields/app_textfields.dart';
import 'package:material_ui/material_ui.dart';

class FamilyRegistrationPage extends StatefulWidget {
  final List<String> wardOptions;
  final ValueChanged<Map<String, dynamic>>? onSubmit;

  const FamilyRegistrationPage({
    super.key,
    this.wardOptions = const [
      "ward 1",
      "ward 1",
      "ward 1",
      "ward 1",
      "ward 1",
    ],
    this.onSubmit,
  });

  @override
  State<FamilyRegistrationPage> createState() =>
      _FamilyRegistrationPageState();
}

class _FamilyRegistrationPageState
    extends State<FamilyRegistrationPage> {

  // PAGE CONTROLLER
  final PageController _pageController = PageController();

  final ValueNotifier<int> _currentStep = ValueNotifier(0);

  // PERSONAL DETAILS
  final TextEditingController _fullNameController =
      TextEditingController();

  final TextEditingController _mobileController =
      TextEditingController();

  // ADDRESS DETAILS
  final TextEditingController _houseNameController =
      TextEditingController();

  final TextEditingController _addressController =
      TextEditingController();

  final ValueNotifier<String?> _selectedWard =
      ValueNotifier(null);

  // FAMILY DETAILS
  final TextEditingController _memberNameController =
      TextEditingController();

  final ValueNotifier<String?> _selectedGender =
      ValueNotifier(null);

  final ValueNotifier<String?> _selectedRelation =
      ValueNotifier(null);

  final ValueNotifier<List<Map<String, String>>> _familyMembers =
      ValueNotifier([]);

  final List<String> _genderOptions = [
    'Male',
    'Female',
    'Other',
  ];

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
          _showMessage(l10n.requiredFields);
          return false;
        }

        return true;

      case 1:
        if (_houseNameController.text.trim().isEmpty ||
            _addressController.text.trim().isEmpty ||
            _selectedWard.value == null) {
          _showMessage(l10n.requiredFields);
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
      _showMessage(l10n.requiredFields);
      return false;
    }

    final member = <String, String>{
      'name': name,
      'gender': gender,
      'relation': relation,
    };

    _familyMembers.value = [
      ..._familyMembers.value,
      member,
    ];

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

  // SNACKBAR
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

            // NEXT AND PREVIOUS BUTTONS
            _buildNavigationButtons(),
          ],
        ),
      ),
    );
  }

  // STEP 1: PERSONAL DETAILS
  Widget _buildPersonalDetailsPage() {
    final l10n = AppLocalizations.of(context)!;

    return _buildPageLayout(
      title: 'Personal details',
      description: 'Enter your personal information.',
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
      title: 'Add address details',
      description: 'Provide your residential information.',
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
      title: 'Add family members',
      description: 'Register the members of your family.',

      // FAMILY PREVIEW BELOW THE HEADING
      topContent: _buildFamilyPreview(),

      children: [
        AppTextField(
          label: 'Family member',
          hint: 'Enter member name',
          controller: _memberNameController,
          keyboardType: TextInputType.name,
        ),

        SizedBox(height: AppSizes.paddingMD),

        _buildDropdown(
          label: 'Gender',
          hint: 'Select gender',
          notifier: _selectedGender,
          options: _genderOptions,
        ),

        SizedBox(height: AppSizes.paddingMD),

        _buildDropdown(
          label: 'Relationship',
          hint: 'Select relationship',
          notifier: _selectedRelation,
          options: _relationOptions,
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
              'Add member',
              style: AppFonts.button.copyWith(
                color: AppColors.primary,
              ),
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
          keyboardDismissBehavior:
              ScrollViewKeyboardDismissBehavior.onDrag,

          padding: EdgeInsets.symmetric(
            horizontal: AppSizes.paddingMD,
          ),

          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: constraints.maxHeight,
            ),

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
                  padding: EdgeInsets.only(
                    bottom: AppSizes.paddingLG,
                  ),
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.stretch,
                    children: children,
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
                'Step ${currentStep + 1} of 3',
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

                      height: 4,

                      margin: EdgeInsets.only(
                        right: index == 2
                            ? 0
                            : AppSizes.paddingXS,
                      ),

                      decoration: BoxDecoration(
                        color: index <= currentStep
                            ? AppColors.primary
                            : AppColors.border,

                        borderRadius: BorderRadius.circular(
                          AppSizes.radiusSM,
                        ),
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

            borderRadius: BorderRadius.circular(
              AppSizes.radiusLG,
            ),

            border: Border.all(
              color: AppColors.border,
            ),
          ),

          child: Column(
            children: [
              // PRIMARY FAMILY MEMBER
              ValueListenableBuilder<TextEditingValue>(
                valueListenable: _fullNameController,
                builder: (context, value, child) {
                  return _buildMemberAvatar(
                    name: value.text.trim().isEmpty
                        ? 'You'
                        : value.text.trim(),
                    relation: 'Primary member',
                  );
                },
              ),

              if (members.isNotEmpty) ...[
                Container(
                  width: 1,
                  height: 24,
                  color: AppColors.primary.withValues(
                    alpha: 0.4,
                  ),
                ),

                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: AppSizes.paddingMD,
                  runSpacing: AppSizes.paddingMD,
                  children: List.generate(
                    members.length,
                    (index) {
                      final member = members[index];

                      return _buildMemberAvatar(
                        name: member['name']!,
                        relation: member['relation']!,
                        onRemove: () =>
                            _removeFamilyMember(index),
                      );
                    },
                  ),
                ),
              ],

              SizedBox(height: AppSizes.paddingMD),

              Text(
                '${members.length + 1} family members',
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
    VoidCallback? onRemove,
  }) {
    return SizedBox(
      width: 90,

      child: Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              CircleAvatar(
                radius: 27,
                backgroundColor:
                    AppColors.primary.withValues(alpha: 0.1),

                child: Icon(
                  Icons.person_rounded,
                  color: AppColors.primary,
                  size: 30,
                ),
              ),

              if (onRemove != null)
                Positioned(
                  top: -3,
                  right: -3,
                  child: GestureDetector(
                    onTap: onRemove,
                    child: const CircleAvatar(
                      radius: 10,
                      backgroundColor: AppColors.secondary,
                      child: Icon(
                        Icons.close,
                        size: 12,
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
              borderRadius: BorderRadius.circular(
                AppSizes.radiusSM,
              ),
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
            style: AppFonts.caption.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  // COMMON DROPDOWN
  Widget _buildDropdown({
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

              icon: Icon(
                Icons.keyboard_arrow_down_rounded,
                color: AppColors.textPrimary,
              ),

              hint: Text(
                hint,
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

                disabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(
                    AppSizes.radiusMD,
                  ),
                  borderSide: const BorderSide(
                    color: AppColors.border,
                  ),
                ),
              ),

              items: options.map((option) {
                return DropdownMenuItem<String>(
                  value: option,
                  child: Text(option),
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
            children: [
              if (currentStep > 0)
                SizedBox(
                  height: AppSizes.buttonHeight * 0.9,

                  child: OutlinedButton(
                    onPressed: _previousPage,

                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.primary,

                      side: const BorderSide(
                        color: AppColors.primary,
                      ),

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          AppSizes.radiusMD,
                        ),
                      ),
                    ),

                    child: Text(
                      'Previous',
                      style: AppFonts.button,
                    ),
                  ),
                ),

              const Spacer(),

              SizedBox(
                height: AppSizes.buttonHeight * 0.9,

                child: ElevatedButton(
                  onPressed: _nextPage,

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
                    currentStep == 2 ? 'Complete' : 'Next',
                    style: AppFonts.button,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}