import 'package:church_user/core/language/l10n/generated/app_localizations.dart';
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
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: AppSizes.paddingMD,
            vertical: AppSizes.paddingMD,
          ),
          child: Column(
            children: [
              _buildReceiptCard(context),
              SizedBox(height: AppSizes.marginLG),
              _buildDownloadButton(context),
              SizedBox(height: AppSizes.marginSM),
              _buildShareButton(context),
              SizedBox(height: AppSizes.marginMD),
              TextButton(onPressed: (){
                context.go(AppRoutesConstants.paymentPage);
              }, child: Text(AppLocalizations.of(context)!.close))
            ],
          ),
        ),
      ),
    );
  }

  // Main Receipt Card
  Widget _buildReceiptCard(BuildContext context) {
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
              AppLocalizations.of(context)!.paymentSuccessful,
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
            AppLocalizations.of(context)!.officialParishReceipt('SM-2026-00981'),
            textAlign: TextAlign.center,
            style: AppFonts.caption.copyWith(
              color: AppColors.textLight,
            ),
          ),
          SizedBox(height: AppSizes.marginLG),

          // Details Title
          Text(
            AppLocalizations.of(context)!.paymentDetails,
            style: AppFonts.title.copyWith(
              fontSize: AppSizes.fontMD,
            ),
          ),
          SizedBox(height: AppSizes.marginMD),

          // Details Rows
          _buildDetailRow(
            label: AppLocalizations.of(context)!.category,
            value: AppLocalizations.of(context)!.generalOffering,
          ),
          const Divider(),
          _buildDetailRow(
            label: AppLocalizations.of(context)!.date,
            value: AppLocalizations.of(context)!.label05Dec2026,
          ),
          const Divider(),
          _buildDetailRow(
            label: AppLocalizations.of(context)!.paymentMode,
            value: 'UPI',
          ),
          const Divider(),
          _buildDetailRow(
            label: AppLocalizations.of(context)!.parish,
            value: AppLocalizations.of(context)!.stMarySParish,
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
          Expanded(
            child: Text(
              label,
              style: AppFonts.bodySecondary,
            ),
          ),
          SizedBox(width: AppSizes.marginSM),
          Flexible(
            child: Text(
              value,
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

  // Download PDF Button
  Widget _buildDownloadButton(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(
        minWidth: double.infinity,
        minHeight: AppSizes.buttonHeight,
      ),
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
          AppLocalizations.of(context)!.downloadPdfReceipt,
          style: AppFonts.button,
        ),
      ),
    );
  }

  // Share via WhatsApp Button
  Widget _buildShareButton(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(
        minWidth: double.infinity,
        minHeight: AppSizes.buttonHeight,
      ),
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
          AppLocalizations.of(context)!.shareViaWhatsapp,
          style: AppFonts.button.copyWith(
            color: AppColors.primary,
          ),
        ),
      ),
    );
  }
}