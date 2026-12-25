import 'package:church_user/shared/widgets/app_bar/app_bar.dart';
import 'package:church_user/shared/widgets/app_textfields/app_dropdown.dart';
import 'package:church_user/shared/widgets/app_textfields/app_field_label.dart';
import 'package:church_user/core/language/l10n/generated/app_localizations.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../../../core/theme/app_sizes.dart';

class EventDetailsRegistrationPage extends StatefulWidget {
  const EventDetailsRegistrationPage({super.key});

  @override
  State<EventDetailsRegistrationPage> createState() =>
      _EventDetailsRegistrationPageState();
}

class _EventDetailsRegistrationPageState
    extends State<EventDetailsRegistrationPage> {
  String? _selectedFamilyMember = 'Vipin Karma';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppAppBar.inline(
              title: AppLocalizations.of(context)!.eventDetailsRegistration,
              subtitle: AppLocalizations.of(context)!
                  .stMarySParishMemberServices,
              actionIcon: Icons.upload_outlined,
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
                    _buildEventBanner(),
                    SizedBox(height: AppSizes.marginMD),
                    _buildEventInfoSection(),
                    SizedBox(height: AppSizes.marginMD),
                    const Divider(),
                    SizedBox(height: AppSizes.marginMD),
                    _buildRegistrationNotice(),
                    SizedBox(height: AppSizes.marginSM),
                    _buildFamilyMemberDropdown(),
                    SizedBox(height: AppSizes.marginLG),
                    _buildRegisterButton(),
                    SizedBox(height: AppSizes.marginMD),
                    _buildEntryPassCard(),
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

  // Event Banner
  Widget _buildEventBanner() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppSizes.paddingMD),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(AppSizes.radiusLG),
      ),
      child: Stack(
        children: [
          // Cross watermark
          Positioned(
            right: 0,
            top: 0,
            child: Icon(
              Icons.add_rounded,
              color: AppColors.white.withOpacity(0.12),
              size: AppSizes.iconXL * 2,
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSizes.paddingSM,
                  vertical: AppSizes.paddingXS,
                ),
                decoration: BoxDecoration(
                  color: AppColors.white.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(AppSizes.radiusXL),
                ),
                child: Text(
                  AppLocalizations.of(context)!.parishEvent,
                  style: AppFonts.caption.copyWith(
                    color: AppColors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              SizedBox(height: AppSizes.marginMD),
              Text(
                AppLocalizations.of(context)!.annualParishRetreat,
                style: AppFonts.heading3.copyWith(color: AppColors.white),
              ),
              SizedBox(height: AppSizes.marginXS),
              Text(
                AppLocalizations.of(context)!
                    .faithFellowshipAndReflectionParishHall,
                style: AppFonts.caption.copyWith(
                  color: AppColors.white.withOpacity(0.9),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Event Info Section
  Widget _buildEventInfoSection() {
    return Column(
      children: [
        _buildInfoRow(
          label: AppLocalizations.of(context)!.date,
          value: AppLocalizations.of(context)!.label20Dec2026,
        ),
        SizedBox(height: AppSizes.marginSM),
        const Divider(),
        SizedBox(height: AppSizes.marginSM),
        _buildInfoRow(
          label: AppLocalizations.of(context)!.time,
          value: AppLocalizations.of(context)!.label900Am400Pm,
        ),
        SizedBox(height: AppSizes.marginSM),
        const Divider(),
        SizedBox(height: AppSizes.marginSM),
        _buildInfoRow(
          label: AppLocalizations.of(context)!.venue,
          value: AppLocalizations.of(context)!.parishAuditorium,
        ),
      ],
    );
  }

  Widget _buildInfoRow({required String label, required String value}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(child: Text(label, style: AppFonts.bodySecondary)),
        SizedBox(width: AppSizes.marginSM),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: AppFonts.body.copyWith(fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }

  // Registration Notice
  Widget _buildRegistrationNotice() {
    return Text(
      AppLocalizations.of(context)!
          .registerFamilyMembersToGenerateAnEntryPassQrCode,
      style: AppFonts.caption,
    );
  }

  // Family Member Dropdown
  Widget _buildFamilyMemberDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppFieldLabel(AppLocalizations.of(context)!.familyMember),
        AppDropdown(
          value: _selectedFamilyMember,
          items: const ['Vipin Karma', 'Maria Thomas', 'Joseph Mathew'],
          onChanged: (newValue) {
            setState(() {
              _selectedFamilyMember = newValue;
            });
          },
        ),
      ],
    );
  }

  // Register Button
  Widget _buildRegisterButton() {
    return ConstrainedBox(
      constraints: BoxConstraints(
        minWidth: double.infinity,
        minHeight: AppSizes.buttonHeight,
      ),
      child: ElevatedButton(
        onPressed: () {
          // TODO: Register for event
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
          AppLocalizations.of(context)!.registerForEvent,
          style: AppFonts.button,
        ),
      ),
    );
  }

  // Entry Pass Card
  Widget _buildEntryPassCard() {
    return InkWell(
      onTap: () {
        // TODO: View entry pass QR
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
                    AppLocalizations.of(context)!.yourEntryPass,
                    style: AppFonts.body.copyWith(fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: AppSizes.marginXS),
                  Text(
                    AppLocalizations.of(context)!
                        .qrPassAppearsAfterRegistration,
                    style: AppFonts.caption,
                  ),
                ],
              ),
            ),
            SizedBox(width: AppSizes.marginSM),
            Icon(
              Icons.qr_code_2_rounded,
              color: AppColors.textPrimary,
              size: AppSizes.iconMD,
            ),
          ],
        ),
      ),
    );
  }
}
