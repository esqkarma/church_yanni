import 'package:church_user/core/app_routers/app_routes_constants.dart';
import 'package:church_user/core/theme/app_colors.dart';
import 'package:church_user/core/theme/app_fonts.dart';
import 'package:church_user/core/theme/app_sizes.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';



class OfflineCollectionLogPage extends StatefulWidget {
  const OfflineCollectionLogPage({super.key});

  @override
  State<OfflineCollectionLogPage> createState() =>
      _OfflineCollectionLogPageState();
}

class _OfflineCollectionLogPageState
    extends State<OfflineCollectionLogPage> {
  final TextEditingController _collectedFromController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _referenceController = TextEditingController();

  String? _selectedCollectionType = 'Monthly family subscription';

  @override
  void dispose() {
    _collectedFromController.dispose();
    _amountController.dispose();
    _dateController.dispose();
    _referenceController.dispose();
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
                    _buildCollectedFromField(),
                    SizedBox(height: AppSizes.marginMD),
                    _buildCollectionTypeDropdown(),
                    SizedBox(height: AppSizes.marginMD),
                    _buildAmountField(),
                    SizedBox(height: AppSizes.marginMD),
                    _buildCollectionDateField(),
                    SizedBox(height: AppSizes.marginMD),
                    _buildReferenceField(),
                    SizedBox(height: AppSizes.marginLG),
                    _buildSaveButton(),
                    SizedBox(height: AppSizes.marginLG),
                    _buildRecentEntriesSection(),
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
                  'Offline Collection Log',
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
              context.push(AppRoutesConstants.recentCashCollectionsPage);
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Cash collection log',
          style: AppFonts.heading3,
        ),
        SizedBox(height: AppSizes.marginXS),
        Text(
          'Record offline cash subscriptions received during unit meetings for office reconciliation.',
          style: AppFonts.bodySecondary,
        ),
      ],
    );
  }

  // Collected From Field
  Widget _buildCollectedFromField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel('Collected from'),
        _buildTextField(
          controller: _collectedFromController,
          hintText: 'Family / member name',
        ),
      ],
    );
  }

  // Collection Type Dropdown
  Widget _buildCollectionTypeDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel('Collection type'),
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
              value: _selectedCollectionType,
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
                'Monthly family subscription',
                'Annual family subscription',
                'Special offering',
                'Parish feast fund',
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
                  _selectedCollectionType = newValue;
                });
              },
            ),
          ),
        ),
      ],
    );
  }

  // Amount Received Field
  Widget _buildAmountField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel('Amount received'),
        _buildTextField(
          controller: _amountController,
          hintText: 'Amount in INR',
          keyboardType: TextInputType.number,
        ),
      ],
    );
  }

  // Collection Date Field
  Widget _buildCollectionDateField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel('Collection date'),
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
                        ? 'dd - mm - yyyy'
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

  // Reference / Notes Field
  Widget _buildReferenceField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel('Reference / notes'),
        _buildTextField(
          controller: _referenceController,
          hintText: 'Optional reference',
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

  // Save Collection Entry Button
  Widget _buildSaveButton() {
    return SizedBox(
      width: double.infinity,
      height: AppSizes.buttonHeight,
      child: ElevatedButton(
        onPressed: () {
          // TODO: Save collection entry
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
          'Save Collection Entry',
          style: AppFonts.button,
        ),
      ),
    );
  }

  // Recent Entries Section
  Widget _buildRecentEntriesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Recent entries',
          style: AppFonts.title.copyWith(
            fontSize: AppSizes.fontMD,
          ),
        ),
        SizedBox(height: AppSizes.marginSM),
        _buildRecentEntryTile(
          title: 'Thomas Villa',
          subtitle: 'Monthly subscription · ₹800 · 02 Dec 2026',
          status: 'Logged',
        ),
      ],
    );
  }

  // Individual Recent Entry Tile
  Widget _buildRecentEntryTile({
    required String title,
    required String subtitle,
    required String status,
  }) {
    return InkWell(
      onTap: () {
        // TODO: View entry details
      },
      child: Container(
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppFonts.body.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: AppSizes.marginXS),
                  Text(
                    subtitle,
                    style: AppFonts.caption,
                  ),
                ],
              ),
            ),
            SizedBox(width: AppSizes.marginSM),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: AppSizes.paddingSM,
                vertical: AppSizes.paddingXS,
              ),
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(AppSizes.radiusXL),
              ),
              child: Text(
                status,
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
}