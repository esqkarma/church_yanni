import 'package:church_user/shared/widgets/app_textfields/app_dropdown.dart';
import 'package:church_user/shared/widgets/app_textfields/app_field_label.dart';
import 'package:church_user/shared/widgets/app_bar/app_bar.dart';
import 'package:church_user/core/language/l10n/generated/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../../../core/theme/app_sizes.dart';

class ParishBloodDonorsPage extends StatefulWidget {
  const ParishBloodDonorsPage({super.key});

  @override
  State<ParishBloodDonorsPage> createState() => _ParishBloodDonorsPageState();
}

class _ParishBloodDonorsPageState extends State<ParishBloodDonorsPage> {
  // Dropdown states
  String? _selectedBloodGroup = 'All groups';
  String? _selectedWard = 'All wards';

@override
  void initState() {
debugPrintStack(label: 'BLOOD PAGE OPENED BY');
    super.initState();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: const AppAppBar(title: ''),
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
              _buildFilters(),
              SizedBox(height: AppSizes.marginLG),
              _buildDonorList(),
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
          AppLocalizations.of(context)!.parishBloodDonors,
          style: AppFonts.heading2,
        ),
        SizedBox(height: AppSizes.marginSM),
        Text(
          AppLocalizations.of(context)!.onlyMembersWhoOptedInAreListed,
          style: AppFonts.bodySecondary,
        ),
      ],
    );
  }

  // Filters
  Widget _buildFilters() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppFieldLabel(AppLocalizations.of(context)!.bloodGroup, style: AppFonts.title.copyWith(fontSize: AppSizes.fontMD)),
        AppDropdown(
          optionLabel: _optionLabel,
          value: _selectedBloodGroup,
          items: ['All groups', 'A+', 'A-', 'B+', 'B-', 'O+', 'O-', 'AB+', 'AB-'],
          onChanged: (newValue) {
            setState(() {
              _selectedBloodGroup = newValue;
            });
          },
        ),
        SizedBox(height: AppSizes.marginMD),
        
        AppFieldLabel(AppLocalizations.of(context)!.ward, style: AppFonts.title.copyWith(fontSize: AppSizes.fontMD)),
        AppDropdown(
          optionLabel: _optionLabel,
          value: _selectedWard,
          items: ['All wards', 'Ward 1', 'Ward 2', 'Ward 3', 'Ward 4'],
          onChanged: (newValue) {
            setState(() {
              _selectedWard = newValue;
            });
          },
        ),
      ],
    );
  }

  // Donor List
  Widget _buildDonorList() {
    return Column(
      children: [
        _buildDonorTile(
          name: 'Anu Thomas',
          bloodGroup: 'O+',
          ward: AppLocalizations.of(context)!.ward2,
        ),
        const Divider(),
        _buildDonorTile(
          name: 'Joseph Mathew',
          bloodGroup: 'O+',
          ward: AppLocalizations.of(context)!.ward4,
        ),
        const Divider(),
        _buildDonorTile(
          name: 'Mary George',
          bloodGroup: 'O+',
          ward: AppLocalizations.of(context)!.ward12,
        ),
      ],
    );
  }

  // Individual Donor Tile
  Widget _buildDonorTile({
    required String name,
    required String bloodGroup,
    required String ward,
  }) {
    return InkWell(
      onTap: () {
        // TODO: Navigate to donor details
      },
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: AppSizes.paddingMD),
        child: Row(
          children: [
            // Icon Container
            Container(
              padding: EdgeInsets.all(AppSizes.paddingSM),
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(AppSizes.radiusMD),
              ),
              child: Icon(
                Icons.favorite_border_rounded,
                color: AppColors.primaryDark,
                size: AppSizes.iconMD,
              ),
            ),
            
            SizedBox(width: AppSizes.marginMD),

            // Text Details
            Expanded(
              flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: AppFonts.title.copyWith(
                      color: AppColors.textPrimary,
                    ),
                  ),
                  SizedBox(height: AppSizes.marginXS),
                  Text(
                    '$bloodGroup · $ward',
                    style: AppFonts.caption,
                  ),
                ],
              ),
            ),
            
            SizedBox(width: AppSizes.marginSM),

            // Status Badge
            Flexible(
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSizes.paddingMD,
                  vertical: AppSizes.paddingXS,
                ),
                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(AppSizes.radiusXL),
                ),
                child: Text(
                  AppLocalizations.of(context)!.optedIn,
                  style: AppFonts.caption.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _optionLabel(String value) => switch (value) {
    "All groups" => AppLocalizations.of(context)!.allGroups,
    "All wards" => AppLocalizations.of(context)!.allWards,
    "Ward 1" => AppLocalizations.of(context)!.ward12,
    "Ward 2" => AppLocalizations.of(context)!.ward2,
    "Ward 3" => AppLocalizations.of(context)!.ward3,
    "Ward 4" => AppLocalizations.of(context)!.ward4,
    _ => value,
  };
}
