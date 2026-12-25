import 'package:church_user/shared/widgets/app_textfields/app_dropdown.dart';
import 'package:church_user/shared/widgets/app_textfields/app_field_label.dart';
import 'package:church_user/shared/widgets/app_bar/app_bar.dart';
import 'package:church_user/core/language/l10n/generated/app_localizations.dart';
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
      body: SafeArea(
        child: Column(
          children: [
            AppAppBar.inline(
              title: AppLocalizations.of(context)!.offlineCollectionLog,
              subtitle: AppLocalizations.of(context)!.stMarySParishMemberServices,
              actionIcon: Icons.history,
              onAction: () => context.push(AppRoutesConstants.recentCashCollectionsPage),
              actionTooltip: AppLocalizations.of(context)!.recentCashCollections,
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

  // Header
  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context)!.cashCollectionLog,
          style: AppFonts.heading3,
        ),
        SizedBox(height: AppSizes.marginXS),
        Text(
          AppLocalizations.of(context)!.recordOfflineCashSubscriptionsReceivedDuringUnitMeetingsForOff,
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
        AppFieldLabel(AppLocalizations.of(context)!.collectedFrom),
        _buildTextField(
          controller: _collectedFromController,
          hintText: AppLocalizations.of(context)!.familyMemberName,
        ),
      ],
    );
  }

  // Collection Type Dropdown
  Widget _buildCollectionTypeDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppFieldLabel(AppLocalizations.of(context)!.collectionType),
        AppDropdown(
          value: _selectedCollectionType,
          optionLabel: _optionLabel,
          items: [
            'Monthly family subscription',
            'Annual family subscription',
            'Special offering',
            AppLocalizations.of(context)!.parishFeastFund2,
          ],
          onChanged: (newValue) {
            setState(() {
              _selectedCollectionType = newValue;
            });
          },
        ),
      ],
    );
  }

  // Amount Received Field
  Widget _buildAmountField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppFieldLabel(AppLocalizations.of(context)!.amountReceived),
        _buildTextField(
          controller: _amountController,
          hintText: AppLocalizations.of(context)!.amountInInr,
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
        AppFieldLabel(AppLocalizations.of(context)!.collectionDate),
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
                        ? AppLocalizations.of(context)!.ddMmYyyy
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
        AppFieldLabel(AppLocalizations.of(context)!.referenceNotes),
        _buildTextField(
          controller: _referenceController,
          hintText: AppLocalizations.of(context)!.optionalReference,
        ),
      ],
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
    return ConstrainedBox(
      constraints: BoxConstraints(
        minWidth: double.infinity,
        minHeight: AppSizes.buttonHeight,
      ),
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
          AppLocalizations.of(context)!.saveCollectionEntry,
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
          AppLocalizations.of(context)!.recentEntries,
          style: AppFonts.title.copyWith(
            fontSize: AppSizes.fontMD,
          ),
        ),
        SizedBox(height: AppSizes.marginSM),
        _buildRecentEntryTile(
          title: 'Thomas Villa',
          subtitle: AppLocalizations.of(context)!.monthlySubscription80002Dec2026,
          status: AppLocalizations.of(context)!.logged,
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
                flex: 2,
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
            Flexible(
              child: Container(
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
            ),
          ],
        ),
      ),
    );
  }

  String _optionLabel(String value) => switch (value) {
    "Monthly family subscription" => AppLocalizations.of(context)!.monthlyFamilySubscription,
    "Annual family subscription" => AppLocalizations.of(context)!.annualFamilySubscription,
    "Special offering" => AppLocalizations.of(context)!.specialOffering,
    _ => value,
  };
}
