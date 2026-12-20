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
              _buildHeader(),
              SizedBox(height: AppSizes.marginMD),
              _buildSummaryCards(),
              SizedBox(height: AppSizes.marginLG),
              _buildSectionTitle('Monthly status'),
              SizedBox(height: AppSizes.marginSM),
              _buildMonthlyList(),
              SizedBox(height: AppSizes.marginLG),
              _buildPayButton(),
              SizedBox(height: AppSizes.marginMD),
            ],
          ),
        ),
      ),
    );
  }

  // Header
  Widget _buildHeader() {
    return Text(
      'Family subscription · Pori / Vari',
      style: AppFonts.heading3,
    );
  }

  // Summary Cards
  Widget _buildSummaryCards() {
    return Row(
      children: [
        Expanded(
          child: _buildSummaryCard(
            label: 'Annual amount',
            amount: '₹9,600',
          ),
        ),
        SizedBox(width: AppSizes.marginMD),
        Expanded(
          child: _buildSummaryCard(
            label: 'Pending arrears',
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
  Widget _buildMonthlyList() {
    final months = [
      {'month': 'January 2026', 'status': 'Paid'},
      {'month': 'February 2026', 'status': 'Paid'},
      {'month': 'March 2026', 'status': 'Paid'},
      {'month': 'April 2026', 'status': 'Paid'},
      {'month': 'May 2026', 'status': 'Paid'},
      {'month': 'June 2026', 'status': 'Paid'},
      {'month': 'July 2026', 'status': 'Paid'},
      {'month': 'August 2026', 'status': 'Paid'},
      {'month': 'September 2026', 'status': 'Paid'},
      {'month': 'October 2026', 'status': 'Pending'},
      {'month': 'November 2026', 'status': 'Pending'},
      {'month': 'December 2026', 'status': 'Pending'},
    ];

    return Column(
      children: List.generate(months.length, (index) {
        final item = months[index];
        final isLast = index == months.length - 1;

        return Column(
          children: [
            _buildMonthTile(
              month: item['month']!,
              status: item['status']!,
            ),
            if (!isLast) _buildDivider(),
          ],
        );
      }),
    );
  }

  // Individual Month Tile
  Widget _buildMonthTile({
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
              child: Text(
                month,
                style: AppFonts.body,
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: AppSizes.paddingSM,
                vertical: AppSizes.paddingXS,
              ),
              decoration: BoxDecoration(
                color: isPaid ? AppColors.background : AppColors.warning.withOpacity(0.1),
                borderRadius: BorderRadius.circular(AppSizes.radiusXL),
              ),
              child: Text(
                status,
                style: AppFonts.caption.copyWith(
                  color: isPaid ? AppColors.success : AppColors.warning,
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

  // Pay Pending Dues Button
  Widget _buildPayButton() {
    return SizedBox(
      width: double.infinity,
      height: AppSizes.buttonHeight,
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
          'Pay pending dues',
          style: AppFonts.button,
        ),
      ),
    );
  }
}