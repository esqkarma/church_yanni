import 'package:church_user/shared/widgets/responsive_card_grid.dart';
import 'package:church_user/core/language/l10n/generated/app_localizations.dart';
import 'package:church_user/core/app_routers/app_routes_constants.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../../../core/theme/app_sizes.dart';
import 'package:go_router/go_router.dart';

class OfferingsAndPayPage extends StatelessWidget {
  const OfferingsAndPayPage({super.key});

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
              _buildHeaderBanner(context),
              SizedBox(height: AppSizes.marginLG),
              _buildSummaryCards(context),
              SizedBox(height: AppSizes.marginLG),
              _buildSectionTitle(AppLocalizations.of(context)!.paymentServices),
              SizedBox(height: AppSizes.marginSM),
              _buildServiceCards(context),
              SizedBox(height: AppSizes.marginLG),
              _buildSectionTitle(AppLocalizations.of(context)!.recentPayments),
              SizedBox(height: AppSizes.marginSM),
              _buildRecentPayments(context),
            ],
          ),
        ),
      ),
    );
  }

  // Header Banner
  Widget _buildHeaderBanner(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppSizes.paddingMD),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(AppSizes.radiusLG),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppLocalizations.of(context)!.offeringsPay,
            style: AppFonts.heading3.copyWith(
              color: AppColors.white,
            ),
          ),
          SizedBox(height: AppSizes.marginXS),
          Text(
            AppLocalizations.of(context)!.viewDuesMakeContributionsAndAccessReceipts,
            style: AppFonts.bodySecondary.copyWith(
              color: AppColors.white,
            ),
          ),
        ],
      ),
    );
  }

  // Summary Cards (Pending dues & Paid this year)
  Widget _buildSummaryCards(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _buildSummaryCard(
            label: AppLocalizations.of(context)!.pendingDues,
            amount: '₹2,400',
            subtitle: AppLocalizations.of(context)!.familySubscription,
          ),
        ),
        SizedBox(width: AppSizes.marginMD),
        Expanded(
          child: _buildSummaryCard(
            label: AppLocalizations.of(context)!.paidThisYear,
            amount: '₹8,000',
            subtitle: AppLocalizations.of(context)!.contributionTotal,
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryCard({
    required String label,
    required String amount,
    required String subtitle,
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
          SizedBox(height: AppSizes.marginXS),
          Text(
            subtitle,
            style: AppFonts.caption.copyWith(
              color: AppColors.textLight,
            ),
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

  // Payment Services
Widget _buildServiceCards(BuildContext context) {
  return ResponsiveCardGrid(
    children: [
      _buildServiceCard(
        icon: Icons.receipt_long_rounded,
        title: AppLocalizations.of(context)!.subscriptionLedger,
        subtitle: AppLocalizations.of(context)!.poriVariDues,
        onTap: () {
          context.push(
            AppRoutesConstants.paymentPage +
                AppRoutesConstants.familySubscriptionPage,
          );
        },
      ),
      _buildServiceCard(
        icon: Icons.favorite_border_rounded,
        title: AppLocalizations.of(context)!.makeAnOffering,
        subtitle: AppLocalizations.of(context)!.fundsAndDonations,
        onTap: () {
          context.push(
            AppRoutesConstants.paymentPage +
                AppRoutesConstants.chooseOfferingCategoryPage,
          );
        },
      ),
      _buildServiceCard(
        icon: Icons.request_page,
        title: AppLocalizations.of(context)!.prayerRequest,
        subtitle: AppLocalizations.of(context)!.requestForAPrayer,
        onTap: () {
          context.push(AppRoutesConstants.prayerRequestPage);
        },
      ),
      _buildServiceCard(
        icon: Icons.holiday_village,
        title: AppLocalizations.of(context)!.holyMassIntention2,
        subtitle: AppLocalizations.of(context)!.holyMassIntention2,
        onTap: () {
          context.push(AppRoutesConstants.holyMassIntentionPage);
        },
      ),
      _buildServiceCard(
        icon: Icons.holiday_village,
        title: AppLocalizations.of(context)!.prayerRequests,
        subtitle: AppLocalizations.of(context)!.allPrayerRequests,
        onTap: () {
          context.push(AppRoutesConstants.myPrayerRequestsPage);
        },
      ),
      _buildServiceCard(
        icon: Icons.price_check,
        title: AppLocalizations.of(context)!.rentalFacilities,
        subtitle: AppLocalizations.of(context)!.rentForAnOccasion,
        onTap: () {
          context.push(AppRoutesConstants.facilityRentalCataloguePage);
        },
      ),
    ],
  );
}
  Widget _buildServiceCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(AppSizes.paddingMD),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(AppSizes.radiusMD),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.all(AppSizes.paddingSM),
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(AppSizes.radiusSM),
              ),
              child: Icon(
                icon,
                color: AppColors.primary,
                size: AppSizes.iconMD,
              ),
            ),
            SizedBox(height: AppSizes.marginSM),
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
    );
  }

  // Recent Payments
  Widget _buildRecentPayments(BuildContext context) {
    return Column(
      children: [
        _buildPaymentTile(context,
          title: AppLocalizations.of(context)!.monthlyFamilyContribution,
          subtitle: AppLocalizations.of(context)!.label80001Dec2026,
        ),
        SizedBox(height: AppSizes.marginSM),
        _buildPaymentTile(context,
          title: AppLocalizations.of(context)!.parishFeastFund2,
          subtitle: AppLocalizations.of(context)!.label100012Nov2026,
        ),
      ],
    );
  }

  Widget _buildPaymentTile(BuildContext context, {
    required String title,
    required String subtitle,
  }) {
    return InkWell(
      onTap: () {
        // TODO: View receipt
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
                  AppLocalizations.of(context)!.paid,
                  style: AppFonts.caption.copyWith(
                    color: AppColors.success,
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