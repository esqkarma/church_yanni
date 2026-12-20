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
              _buildHeaderBanner(),
              SizedBox(height: AppSizes.marginLG),
              _buildSummaryCards(),
              SizedBox(height: AppSizes.marginLG),
              _buildSectionTitle('Payment services'),
              SizedBox(height: AppSizes.marginSM),
              _buildServiceCards(context),
              SizedBox(height: AppSizes.marginLG),
              _buildSectionTitle('Recent payments'),
              SizedBox(height: AppSizes.marginSM),
              _buildRecentPayments(),
            ],
          ),
        ),
      ),
    );
  }

  // Header Banner
  Widget _buildHeaderBanner() {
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
            'Offerings & Pay',
            style: AppFonts.heading3.copyWith(
              color: AppColors.white,
            ),
          ),
          SizedBox(height: AppSizes.marginXS),
          Text(
            'View dues, make contributions and access receipts.',
            style: AppFonts.bodySecondary.copyWith(
              color: AppColors.white,
            ),
          ),
        ],
      ),
    );
  }

  // Summary Cards (Pending dues & Paid this year)
  Widget _buildSummaryCards() {
    return Row(
      children: [
        Expanded(
          child: _buildSummaryCard(
            label: 'Pending dues',
            amount: '₹2,400',
            subtitle: 'Family subscription',
          ),
        ),
        SizedBox(width: AppSizes.marginMD),
        Expanded(
          child: _buildSummaryCard(
            label: 'Paid this year',
            amount: '₹8,000',
            subtitle: 'Contribution total',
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
  return GridView.count(
    crossAxisCount: 2,
    shrinkWrap: true,
    physics: const NeverScrollableScrollPhysics(),
    crossAxisSpacing: AppSizes.marginMD,
    mainAxisSpacing: AppSizes.marginMD,
    childAspectRatio: 1.1,
    children: [
      _buildServiceCard(
        icon: Icons.receipt_long_rounded,
        title: 'Subscription Ledger',
        subtitle: 'Pori / Vari dues',
        onTap: () {
          context.push(
            AppRoutesConstants.paymentPage +
                AppRoutesConstants.familySubscriptionPage,
          );
        },
      ),
      _buildServiceCard(
        icon: Icons.favorite_border_rounded,
        title: 'Make an Offering',
        subtitle: 'Funds and donations',
        onTap: () {
          context.push(
            AppRoutesConstants.paymentPage +
                AppRoutesConstants.chooseOfferingCategoryPage,
          );
        },
      ),
      _buildServiceCard(
        icon: Icons.request_page,
        title: 'Prayer Request',
        subtitle: 'Request for a prayer',
        onTap: () {
          context.push(AppRoutesConstants.prayerRequestPage);
        },
      ),
      _buildServiceCard(
        icon: Icons.holiday_village,
        title: 'holy mass Intention',
        subtitle: 'holy mass Intention',
        onTap: () {
          context.push(AppRoutesConstants.holyMassIntentionPage);
        },
      ),
      _buildServiceCard(
        icon: Icons.holiday_village,
        title: 'Prayer Requests',
        subtitle: 'all  prayer requests',
        onTap: () {
          context.push(AppRoutesConstants.myPrayerRequestsPage);
        },
      ),
      _buildServiceCard(
        icon: Icons.price_check,
        title: 'Rental facilities',
        subtitle: 'Rent for an occation',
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
  Widget _buildRecentPayments() {
    return Column(
      children: [
        _buildPaymentTile(
          title: 'Monthly family contribution',
          subtitle: '₹800 · 01 Dec 2026',
        ),
        SizedBox(height: AppSizes.marginSM),
        _buildPaymentTile(
          title: 'Parish feast fund',
          subtitle: '₹1,000 · 12 Nov 2026',
        ),
      ],
    );
  }

  Widget _buildPaymentTile({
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
                'Paid',
                style: AppFonts.caption.copyWith(
                  color: AppColors.success,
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