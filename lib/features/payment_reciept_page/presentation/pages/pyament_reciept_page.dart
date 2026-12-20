import 'package:church_user/core/app_routers/app_routes_constants.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../../../core/theme/app_sizes.dart';

class PaymentReceiptPage extends StatelessWidget {
  const PaymentReceiptPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: AppSizes.paddingMD,
            vertical: AppSizes.paddingMD,
          ),
          child: Column(
            children: [
              _buildReceiptCard(),
              SizedBox(height: AppSizes.marginLG),
              _buildDownloadButton(),
              SizedBox(height: AppSizes.marginSM),
              _buildShareButton(),
              SizedBox(height: AppSizes.marginMD),
              TextButton(onPressed: (){
                context.go(AppRoutesConstants.paymentPage);
              }, child: Text('close'))
            ],
          ),
        ),
      ),
    );
  }

  // Main Receipt Card
  Widget _buildReceiptCard() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppSizes.paddingLG),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppSizes.radiusLG),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          // Success Icon
          Icon(
            Icons.check_rounded,
            color: AppColors.success,
            size: AppSizes.iconXL,
          ),
          SizedBox(height: AppSizes.marginSM),

          // Success Badge
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: AppSizes.paddingMD,
              vertical: AppSizes.paddingXS,
            ),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(AppSizes.radiusXL),
            ),
            child: Text(
              'PAYMENT SUCCESSFUL',
              style: AppFonts.caption.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          SizedBox(height: AppSizes.marginLG),

          // Amount
          Text(
            '₹1,000',
            style: AppFonts.heading1,
          ),
          SizedBox(height: AppSizes.marginSM),

          // Receipt Reference
          Text(
            'Official parish receipt · Receipt #SM-2026-00981',
            textAlign: TextAlign.center,
            style: AppFonts.caption.copyWith(
              color: AppColors.textLight,
            ),
          ),
          SizedBox(height: AppSizes.marginLG),

          // Details Title
          Text(
            'Payment details',
            style: AppFonts.title.copyWith(
              fontSize: AppSizes.fontMD,
            ),
          ),
          SizedBox(height: AppSizes.marginMD),

          // Details Rows
          _buildDetailRow(
            label: 'Category',
            value: 'General Offering',
          ),
          _buildDivider(),
          _buildDetailRow(
            label: 'Date',
            value: '05 Dec 2026',
          ),
          _buildDivider(),
          _buildDetailRow(
            label: 'Payment mode',
            value: 'UPI',
          ),
          _buildDivider(),
          _buildDetailRow(
            label: 'Parish',
            value: 'St. Mary’s Parish',
          ),
        ],
      ),
    );
  }

  // Detail Row
  Widget _buildDetailRow({
    required String label,
    required String value,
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
            value,
            style: AppFonts.body.copyWith(
              fontWeight: FontWeight.w600,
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

  // Download PDF Button
  Widget _buildDownloadButton() {
    return SizedBox(
      width: double.infinity,
      height: AppSizes.buttonHeight,
      child: ElevatedButton(
        onPressed: () {
          // TODO: Download PDF receipt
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
          'Download PDF Receipt',
          style: AppFonts.button,
        ),
      ),
    );
  }

  // Share via WhatsApp Button
  Widget _buildShareButton() {
    return SizedBox(
      width: double.infinity,
      height: AppSizes.buttonHeight,
      child: ElevatedButton(
        onPressed: () {
          // TODO: Share receipt via WhatsApp
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.background,
          foregroundColor: AppColors.primary,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSizes.radiusMD),
          ),
        ),
        child: Text(
          'Share via WhatsApp',
          style: AppFonts.button.copyWith(
            color: AppColors.primary,
          ),
        ),
      ),
    );
  }
}