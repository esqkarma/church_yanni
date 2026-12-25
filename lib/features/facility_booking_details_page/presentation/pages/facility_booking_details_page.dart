import 'package:church_user/shared/widgets/app_bar/app_bar.dart';
import 'package:church_user/core/language/l10n/generated/app_localizations.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../../../core/theme/app_sizes.dart';

class BookingDetailsPage extends StatelessWidget {
  const BookingDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppAppBar.inline(
              title: AppLocalizations.of(context)!.bookingDetails,
              subtitle: AppLocalizations.of(context)!.stMarySParishMemberServices,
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
                    _buildHeader(context),
                    SizedBox(height: AppSizes.marginMD),
                    _buildBookingSummaryCard(context),
                    SizedBox(height: AppSizes.marginMD),
                    _buildFinancialBreakdown(context),
                    SizedBox(height: AppSizes.marginLG),
                    _buildStatusSection(context),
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
  Widget _buildHeader(BuildContext context) {
    return Text(
      AppLocalizations.of(context)!.myFacilityBooking,
      style: AppFonts.heading3,
    );
  }

  // Booking Summary Card
  Widget _buildBookingSummaryCard(BuildContext context) {
    return InkWell(
      onTap: () {
        // TODO: View booking summary details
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
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
                flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppLocalizations.of(context)!.parishAuditorium,
                    style: AppFonts.title.copyWith(
                      fontSize: AppSizes.fontMD,
                    ),
                  ),
                  SizedBox(height: AppSizes.marginXS),
                  Text(
                    AppLocalizations.of(context)!.weddingReception18Dec2026,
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
                  color: AppColors.warning.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppSizes.radiusXL),
                ),
                child: Text(
                  AppLocalizations.of(context)!.pendingApproval,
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

  // Financial Breakdown
  Widget _buildFinancialBreakdown(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppSizes.paddingMD),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppSizes.radiusMD),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          _buildAmountRow(
            label: AppLocalizations.of(context)!.rent,
            amount: '₹5,000',
          ),
          const Divider(),
          _buildAmountRow(
            label: AppLocalizations.of(context)!.securityDeposit,
            amount: '₹2,000',
          ),
          const Divider(),
          _buildAmountRow(
            label: AppLocalizations.of(context)!.advancePaid,
            amount: '₹2,000',
          ),
        ],
      ),
    );
  }

  Widget _buildAmountRow({
    required String label,
    required String amount,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: AppSizes.paddingSM),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              label,
              style: AppFonts.bodySecondary,
            ),
          ),
          SizedBox(width: AppSizes.marginSM),
          Flexible(
            child: Text(
              amount,
              textAlign: TextAlign.end,
              style: AppFonts.body.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Booking Status Section
  Widget _buildStatusSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context)!.bookingStatus,
          style: AppFonts.title.copyWith(
            fontSize: AppSizes.fontMD,
          ),
        ),
        SizedBox(height: AppSizes.marginSM),
        _buildStatusStep(context,
          stepNumber: '1',
          title: AppLocalizations.of(context)!.pendingApproval,
          subtitle: AppLocalizations.of(context)!.currentStatus,
          isCurrent: true,
        ),
        _buildStatusStep(context,
          stepNumber: '2',
          title: AppLocalizations.of(context)!.confirmed,
          subtitle: AppLocalizations.of(context)!.nextStatusWhenUpdated,
          isCurrent: false,
        ),
        _buildStatusStep(context,
          stepNumber: '3',
          title: AppLocalizations.of(context)!.completed,
          subtitle: AppLocalizations.of(context)!.nextStatusWhenUpdated,
          isCurrent: false,
        ),
        _buildStatusStep(context,
          stepNumber: '4',
          title: AppLocalizations.of(context)!.depositRefunded,
          subtitle: AppLocalizations.of(context)!.nextStatusWhenUpdated,
          isCurrent: false,
        ),
      ],
    );
  }

  // Individual Status Step
  Widget _buildStatusStep(BuildContext context, {
    required String stepNumber,
    required String title,
    required String subtitle,
    required bool isCurrent,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: AppSizes.paddingSM),
      child: Row(
        children: [
          Container(
            width: AppSizes.iconLG,
            height: AppSizes.iconLG,
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(AppSizes.radiusMD),
            ),
            child: Center(
              child: Text(
                stepNumber,
                style: AppFonts.title.copyWith(
                  color: AppColors.primary,
                  fontSize: AppSizes.fontMD,
                ),
              ),
            ),
          ),
          SizedBox(width: AppSizes.marginMD),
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
          if (isCurrent)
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
                AppLocalizations.of(context)!.current,
                style: AppFonts.caption.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
        ],
      ),
    );
  }

}