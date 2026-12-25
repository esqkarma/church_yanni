import 'package:church_user/core/language/l10n/generated/app_localizations.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../../../core/theme/app_sizes.dart';

class FamilySubscriptionPage extends StatelessWidget {
  const FamilySubscriptionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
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
              _buildSummaryCards(context),
              SizedBox(height: AppSizes.marginLG),
              _buildSectionTitle(AppLocalizations.of(context)!.monthlyStatus),
              SizedBox(height: AppSizes.marginSM),
              _buildMonthlyList(context),
              SizedBox(height: AppSizes.marginLG),
              _buildPayButton(context),
              SizedBox(height: AppSizes.marginMD),
            ],
          ),
        ),
      ),
    );
  }

  // Header
  Widget _buildHeader(BuildContext context) {
    return Text(
      AppLocalizations.of(context)!.familySubscriptionPoriVari,
      style: AppFonts.heading3,
    );
  }

  // Summary Cards
  Widget _buildSummaryCards(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _buildSummaryCard(
            label: AppLocalizations.of(context)!.annualAmount,
            amount: '₹9,600',
          ),
        ),
        SizedBox(width: AppSizes.marginMD),
        Expanded(
          child: _buildSummaryCard(
            label: AppLocalizations.of(context)!.pendingArrears,
            amount: '₹2,400',
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryCard({
    required String label,
    required String amount,
  }) {
    return Container(
      padding: EdgeInsets.all(AppSizes.paddingMD),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppSizes.radiusMD),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: AppFonts.caption,
          ),
          SizedBox(height: AppSizes.marginXS),
          Text(
            amount,
            style: AppFonts.heading3,
          ),
        ],
      ),
    );
  }

  // Section Title
  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: AppFonts.title.copyWith(
        fontSize: AppSizes.fontMD,
      ),
    );
  }

  // Monthly List
  Widget _buildMonthlyList(BuildContext context) {
    final months = [
      {'month': AppLocalizations.of(context)!.january2026, 'status': 'Paid'},
      {'month': AppLocalizations.of(context)!.february2026, 'status': 'Paid'},
      {'month': AppLocalizations.of(context)!.march2026, 'status': 'Paid'},
      {'month': AppLocalizations.of(context)!.april2026, 'status': 'Paid'},
      {'month': AppLocalizations.of(context)!.may2026, 'status': 'Paid'},
      {'month': AppLocalizations.of(context)!.june2026, 'status': 'Paid'},
      {'month': AppLocalizations.of(context)!.july2026, 'status': 'Paid'},
      {'month': AppLocalizations.of(context)!.august2026, 'status': 'Paid'},
      {'month': AppLocalizations.of(context)!.september2026, 'status': 'Paid'},
      {'month': AppLocalizations.of(context)!.october2026, 'status': 'Pending'},
      {'month': AppLocalizations.of(context)!.november2026, 'status': 'Pending'},
      {'month': AppLocalizations.of(context)!.december2026, 'status': 'Pending'},
    ];

    return Column(
      children: List.generate(months.length, (index) {
        final item = months[index];
        final isLast = index == months.length - 1;

        return Column(
          children: [
            _buildMonthTile(context,
              month: item['month']!,
              status: item['status']!,
            ),
            if (!isLast) const Divider(),
          ],
        );
      }),
    );
  }

  // Individual Month Tile
  Widget _buildMonthTile(BuildContext context, {
    required String month,
    required String status,
  }) {
    final isPaid = status == 'Paid';

    return InkWell(
      onTap: () {
        // TODO: View month details
      },
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: AppSizes.paddingSM),
        child: Row(
          children: [
            Expanded(
                flex: 2,
              child: Text(
                month,
                style: AppFonts.body,
              ),
            ),
            Flexible(
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSizes.paddingSM,
                  vertical: AppSizes.paddingXS,
                ),
                decoration: BoxDecoration(
                  color: isPaid ? AppColors.background : AppColors.warning.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppSizes.radiusXL),
                ),
                child: Text(
                  isPaid ? AppLocalizations.of(context)!.paid : AppLocalizations.of(context)!.pending,
                  style: AppFonts.caption.copyWith(
                    color: isPaid ? AppColors.success : AppColors.warning,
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

  // Pay Pending Dues Button
  Widget _buildPayButton(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(
        minWidth: double.infinity,
        minHeight: AppSizes.buttonHeight,
      ),
      child: ElevatedButton(
        onPressed: () {
          // TODO: Navigate to payment gateway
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
          AppLocalizations.of(context)!.payPendingDues,
          style: AppFonts.button,
        ),
      ),
    );
  }
}