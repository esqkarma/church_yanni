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
                    _buildBookingSummaryCard(),
                    SizedBox(height: AppSizes.marginMD),
                    _buildFinancialBreakdown(),
                    SizedBox(height: AppSizes.marginLG),
                    _buildStatusSection(),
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
                  'Booking Details',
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
              // TODO: Handle action
            },
            child: Container(
              padding: EdgeInsets.all(AppSizes.paddingSM),
              decoration: BoxDecoration(
                color: AppColors.background,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.upload_outlined,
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
    return Text(
      'My facility booking',
      style: AppFonts.heading3,
    );
  }

  // Booking Summary Card
  Widget _buildBookingSummaryCard() {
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Parish Auditorium',
                    style: AppFonts.title.copyWith(
                      fontSize: AppSizes.fontMD,
                    ),
                  ),
                  SizedBox(height: AppSizes.marginXS),
                  Text(
                    'Wedding Reception · 18 Dec 2026',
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
                color: AppColors.warning.withOpacity(0.1),
                borderRadius: BorderRadius.circular(AppSizes.radiusXL),
              ),
              child: Text(
                'Pending Approval',
                style: AppFonts.caption.copyWith(
                  color: AppColors.warning,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Financial Breakdown
  Widget _buildFinancialBreakdown() {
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
            label: 'Rent',
            amount: '₹5,000',
          ),
          _buildDivider(),
          _buildAmountRow(
            label: 'Security deposit',
            amount: '₹2,000',
          ),
          _buildDivider(),
          _buildAmountRow(
            label: 'Advance paid',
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
          Text(
            label,
            style: AppFonts.bodySecondary,
          ),
          SizedBox(width: AppSizes.marginSM),
          Text(
            amount,
            style: AppFonts.body.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  // Booking Status Section
  Widget _buildStatusSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Booking status',
          style: AppFonts.title.copyWith(
            fontSize: AppSizes.fontMD,
          ),
        ),
        SizedBox(height: AppSizes.marginSM),
        _buildStatusStep(
          stepNumber: '1',
          title: 'Pending Approval',
          subtitle: 'Current status',
          isCurrent: true,
        ),
        _buildStatusStep(
          stepNumber: '2',
          title: 'Confirmed',
          subtitle: 'Next status when updated',
          isCurrent: false,
        ),
        _buildStatusStep(
          stepNumber: '3',
          title: 'Completed',
          subtitle: 'Next status when updated',
          isCurrent: false,
        ),
        _buildStatusStep(
          stepNumber: '4',
          title: 'Deposit Refunded',
          subtitle: 'Next status when updated',
          isCurrent: false,
        ),
      ],
    );
  }

  // Individual Status Step
  Widget _buildStatusStep({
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
                'Current',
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

  // Divider
  Widget _buildDivider() {
    return Divider(
      color: AppColors.divider,
      thickness: 1,
      height: 1,
    );
  }
}