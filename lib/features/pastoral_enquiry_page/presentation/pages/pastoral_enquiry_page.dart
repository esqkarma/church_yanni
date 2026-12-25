import 'package:church_user/shared/widgets/app_textfields/app_dropdown.dart';
import 'package:church_user/shared/widgets/app_textfields/app_field_label.dart';
import 'package:church_user/shared/widgets/app_bar/app_bar.dart';
import 'package:church_user/core/language/l10n/generated/app_localizations.dart';
import 'package:church_user/core/app_routers/app_routes_constants.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../../../core/theme/app_sizes.dart';

class PastoralEnquiryPage extends StatefulWidget {
  const PastoralEnquiryPage({super.key});

  @override
  State<PastoralEnquiryPage> createState() => _PastoralEnquiryPageState();
}

class _PastoralEnquiryPageState extends State<PastoralEnquiryPage> {
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _timeController = TextEditingController();
  final TextEditingController _contactController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();

  String? _selectedRequestType = 'House blessing';

  @override
  void dispose() {
    _dateController.dispose();
    _timeController.dispose();
    _contactController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppAppBar.inline(
              title: AppLocalizations.of(context)!.pastoralEnquiry,
              subtitle: AppLocalizations.of(context)!.stMarySParishMemberServices,
              actionIcon: Icons.history,
              onAction: () => context.push(AppRoutesConstants.submittedPastoralEnquiriesPage),
              actionTooltip: AppLocalizations.of(context)!.submittedPastoralRequests,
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
                    _buildRequestTypeDropdown(),
                    SizedBox(height: AppSizes.marginMD),
                    _buildPreferredDateField(),
                    SizedBox(height: AppSizes.marginMD),
                    _buildPreferredTimeField(),
                    SizedBox(height: AppSizes.marginMD),
                    _buildContactNumberField(),
                    SizedBox(height: AppSizes.marginMD),
                    _buildMessageField(),
                    SizedBox(height: AppSizes.marginLG),
                    _buildSubmitButton(),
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
      AppLocalizations.of(context)!.pastoralEnquiry2,
      style: AppFonts.heading3,
    );
  }

  // Request Type Dropdown
  Widget _buildRequestTypeDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppFieldLabel(AppLocalizations.of(context)!.requestType),
        AppDropdown(
          value: _selectedRequestType,
          optionLabel: _optionLabel,
          items: [
            'House blessing',
            'Pastoral visit',
            'Confession appointment',
            'Other enquiry',
          ],
          onChanged: (newValue) {
            setState(() {
              _selectedRequestType = newValue;
            });
          },
        ),
      ],
    );
  }

  // Preferred Date Field
  Widget _buildPreferredDateField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppFieldLabel(AppLocalizations.of(context)!.preferredDate),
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

  // Preferred Time Field
  Widget _buildPreferredTimeField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppFieldLabel(AppLocalizations.of(context)!.preferredTime),
        GestureDetector(
          onTap: () {
            // TODO: Show time picker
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
                    _timeController.text.isEmpty
                        ? '--:--'
                        : _timeController.text,
                    style: AppFonts.body.copyWith(
                      color: _timeController.text.isEmpty
                          ? AppColors.textLight
                          : AppColors.textPrimary,
                    ),
                  ),
                ),
                Icon(
                  Icons.access_time_rounded,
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

  // Contact Number Field
  Widget _buildContactNumberField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppFieldLabel(AppLocalizations.of(context)!.contactNumber),
        Container(
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(AppSizes.radiusMD),
            border: Border.all(color: AppColors.border),
          ),
          child: TextField(
            controller: _contactController,
            keyboardType: TextInputType.phone,
            style: AppFonts.body,
            decoration: InputDecoration(
              hintText: AppLocalizations.of(context)!.mobileNumber,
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
        ),
      ],
    );
  }

  // Message Field
  Widget _buildMessageField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppFieldLabel(AppLocalizations.of(context)!.message),
        Container(
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(AppSizes.radiusMD),
            border: Border.all(color: AppColors.border),
          ),
          child: TextField(
            controller: _messageController,
            maxLines: 4,
            style: AppFonts.body,
            decoration: InputDecoration(
              hintText: AppLocalizations.of(context)!.shareAnyDetailsRelevantToYourRequest,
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
        ),
      ],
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
          // TODO: Submit enquiry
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
          AppLocalizations.of(context)!.submitEnquiry,
          style: AppFonts.button,
        ),
      ),
    );
  }

  String _optionLabel(String value) => switch (value) {
    "House blessing" => AppLocalizations.of(context)!.houseBlessing,
    "Pastoral visit" => AppLocalizations.of(context)!.pastoralVisit,
    "Confession appointment" => AppLocalizations.of(context)!.confessionAppointment,
    "Other enquiry" => AppLocalizations.of(context)!.otherEnquiry,
    _ => value,
  };
}
