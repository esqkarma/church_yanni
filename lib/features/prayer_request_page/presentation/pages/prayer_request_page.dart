import 'package:church_user/shared/widgets/app_textfields/app_field_label.dart';
import 'package:church_user/core/language/l10n/generated/app_localizations.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../../../core/theme/app_sizes.dart';

class PrayerRequestPage extends StatefulWidget {
  const PrayerRequestPage({super.key});

  @override
  State<PrayerRequestPage> createState() => _PrayerRequestPageState();
}

class _PrayerRequestPageState extends State<PrayerRequestPage> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _requestController = TextEditingController();

  bool _isPublic = true;

  @override
  void dispose() {
    _titleController.dispose();
    _requestController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: AppSizes.paddingMD,
            vertical: AppSizes.paddingMD,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSubtitle(),
              SizedBox(height: AppSizes.marginMD),
              _buildTitleField(),
              SizedBox(height: AppSizes.marginMD),
              _buildRequestField(),
              SizedBox(height: AppSizes.marginMD),
              _buildVisibilityToggle(),
              SizedBox(height: AppSizes.marginMD),
              _buildInfoBanner(),
              SizedBox(height: AppSizes.marginLG),
              _buildSubmitButton(),
              SizedBox(height: AppSizes.marginLG),
              _buildRecentRequestsSection(),
            ],
          ),
        ),
      ),
    );
  }

  // Subtitle
  Widget _buildSubtitle() {
    return Text(
      AppLocalizations.of(context)!.shareAnIntentionWithTheParishPrayerCommunityOrKeepItConfidenti,
      style: AppFonts.bodySecondary,
    );
  }

  // Title Field
  Widget _buildTitleField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppFieldLabel(AppLocalizations.of(context)!.prayerRequestTitle),
        _buildTextField(
          controller: _titleController,
          hintText: AppLocalizations.of(context)!.shortTitle,
        ),
      ],
    );
  }

  // Request Field
  Widget _buildRequestField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppFieldLabel(AppLocalizations.of(context)!.describeYourRequest),
        _buildTextField(
          controller: _requestController,
          hintText: AppLocalizations.of(context)!.writeYourPrayerIntention,
          maxLines: 4,
        ),
      ],
    );
  }

  // Reusable Text Field
  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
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

  // Visibility Toggle
  Widget _buildVisibilityToggle() {
    return Container(
      padding: EdgeInsets.all(AppSizes.paddingXS),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(AppSizes.radiusMD),
      ),
      child: Row(
        children: [
          Expanded(
            child: _buildToggleOption(
              title: AppLocalizations.of(context)!.public,
              isSelected: _isPublic,
              onTap: () {
                setState(() {
                  _isPublic = true;
                });
              },
            ),
          ),
          Expanded(
            child: _buildToggleOption(
              title: AppLocalizations.of(context)!.privateConfidential,
              isSelected: !_isPublic,
              onTap: () {
                setState(() {
                  _isPublic = false;
                });
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildToggleOption({
    required String title,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          vertical: AppSizes.paddingSM,
          horizontal: AppSizes.paddingSM,
        ),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.white : AppColors.background,
          borderRadius: BorderRadius.circular(AppSizes.radiusSM),
        ),
        child: Center(
          child: Text(
            title,
            style: AppFonts.caption.copyWith(
              color: isSelected
                  ? AppColors.primary
                  : AppColors.textSecondary,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ),
      ),
    );
  }

  // Info Banner
  Widget _buildInfoBanner() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppSizes.paddingMD),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppSizes.radiusMD),
        border: Border.all(color: AppColors.border),
      ),
      child: Text(
        AppLocalizations.of(context)!.privateRequestsAreVisibleStrictlyToTheVicarPastor,
        style: AppFonts.caption,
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
          // TODO: Submit prayer request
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
          AppLocalizations.of(context)!.submitPrayerRequest,
          style: AppFonts.button,
        ),
      ),
    );
  }

  // Recent Requests Section
  Widget _buildRecentRequestsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context)!.recentRequests,
          style: AppFonts.title.copyWith(
            fontSize: AppSizes.fontMD,
          ),
        ),
        SizedBox(height: AppSizes.marginSM),
        _buildRecentRequestTile(
          title: AppLocalizations.of(context)!.forFamilyHealth,
          subtitle: AppLocalizations.of(context)!.submitted02Dec2026,
        ),
      ],
    );
  }

  // Recent Request Tile
  Widget _buildRecentRequestTile({
    required String title,
    required String subtitle,
  }) {
    return InkWell(
      onTap: () {
        // TODO: View request details
      },
      child: Container(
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
                  AppLocalizations.of(context)!.submitted,
                  style: AppFonts.caption.copyWith(
                    color: AppColors.warning,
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
}