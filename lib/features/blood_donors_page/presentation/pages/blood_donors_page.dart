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
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        surfaceTintColor: AppColors.white,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new,
            color: AppColors.textPrimary,
            size: AppSizes.iconMD,
          ),
          onPressed: () {},
        ),
      ),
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
          'Parish blood donors',
          style: AppFonts.heading2,
        ),
        SizedBox(height: AppSizes.marginSM),
        Text(
          'Only members who opted in are listed.',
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
        _buildLabel('Blood group'),
        _buildDropdown(
          value: _selectedBloodGroup,
          items: ['All groups', 'A+', 'A-', 'B+', 'B-', 'O+', 'O-', 'AB+', 'AB-'],
          onChanged: (newValue) {
            setState(() {
              _selectedBloodGroup = newValue;
            });
          },
        ),
        SizedBox(height: AppSizes.marginMD),
        
        _buildLabel('Ward'),
        _buildDropdown(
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

  // Reusable Label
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

  // Donor List
  Widget _buildDonorList() {
    return Column(
      children: [
        _buildDonorTile(
          name: 'Anu Thomas',
          bloodGroup: 'O+',
          ward: 'Ward 2',
        ),
        _buildDivider(),
        _buildDonorTile(
          name: 'Joseph Mathew',
          bloodGroup: 'O+',
          ward: 'Ward 4',
        ),
        _buildDivider(),
        _buildDonorTile(
          name: 'Mary George',
          bloodGroup: 'O+',
          ward: 'Ward 1',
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
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: AppSizes.paddingMD,
                vertical: AppSizes.paddingXS,
              ),
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(AppSizes.radiusXL),
              ),
              child: Text(
                'Opted in',
                style: AppFonts.caption.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Divider
  Widget _buildDivider() {
    return Divider(
      color: AppColors.divider,
      thickness: 1,
      height: 1,
    );
  }
}