import 'package:church_user/core/language/l10n/generated/app_localizations.dart';
import 'package:church_user/core/app_routers/app_routes_constants.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../../../core/theme/app_sizes.dart';

class PaymentCheckoutPage extends StatefulWidget {
  const PaymentCheckoutPage({super.key});

  @override
  State<PaymentCheckoutPage> createState() => _PaymentCheckoutPageState();
}

class _PaymentCheckoutPageState extends State<PaymentCheckoutPage> {
  int _selectedMethodIndex = 0;

  List<String> get _paymentMethods => [
    AppLocalizations.of(context)!.upiApps,
    AppLocalizations.of(context)!.scanQrCode,
    AppLocalizations.of(context)!.debitCreditCard,
    AppLocalizations.of(context)!.netBanking,
  ];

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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              SizedBox(height: AppSizes.marginMD),
              _buildOrderSummaryCard(),
              SizedBox(height: AppSizes.marginLG),
              _buildPaymentMethodSection(),
              SizedBox(height: AppSizes.marginLG),
              _buildTotalPayableRow(),
              SizedBox(height: AppSizes.marginMD),
              _buildPayButton(),
              SizedBox(height: AppSizes.marginMD),
              _buildFooterNote(),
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
      AppLocalizations.of(context)!.paymentCheckout,
      style: AppFonts.heading3,
    );
  }

  // Order Summary Card
  Widget _buildOrderSummaryCard() {
    return Container(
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
                  AppLocalizations.of(context)!.parishOffering,
                  style: AppFonts.title.copyWith(
                    fontSize: AppSizes.fontMD,
                  ),
                ),
                SizedBox(height: AppSizes.marginXS),
                Text(
                  AppLocalizations.of(context)!.generalContribution,
                  style: AppFonts.caption,
                ),
              ],
            ),
          ),
          SizedBox(width: AppSizes.marginSM),
          Flexible(
            child: Text(
              '₹1,000',
              style: AppFonts.heading3,
            ),
          ),
        ],
      ),
    );
  }

  // Payment Method Section
  Widget _buildPaymentMethodSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context)!.choosePaymentMethod,
          style: AppFonts.title.copyWith(
            fontSize: AppSizes.fontMD,
          ),
        ),
        SizedBox(height: AppSizes.marginSM),
        Column(
          children: List.generate(_paymentMethods.length, (index) {
            return Column(
              children: [
                _buildPaymentMethodTile(
                  index: index,
                  label: _paymentMethods[index],
                ),
                if (index != _paymentMethods.length - 1) const Divider(),
              ],
            );
          }),
        ),
      ],
    );
  }

  // Individual Payment Method Tile
  Widget _buildPaymentMethodTile({
    required int index,
    required String label,
  }) {
    final isSelected = _selectedMethodIndex == index;

    return InkWell(
      onTap: () {
        setState(() {
          _selectedMethodIndex = index;
        });
      },
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: AppSizes.paddingMD),
        child: Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: AppFonts.body,
              ),
            ),
            SizedBox(width: AppSizes.marginSM),
            Container(
              width: AppSizes.iconMD,
              height: AppSizes.iconMD,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.white,
                border: Border.all(
                  color: isSelected
                      ? AppColors.primary
                      : AppColors.textLight,
                  width: isSelected ? 5.w : 1.5.w,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Total Payable Row
  Widget _buildTotalPayableRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            AppLocalizations.of(context)!.totalPayable,
            style: AppFonts.heading3,
          ),
        ),
        SizedBox(width: AppSizes.marginSM),
        Flexible(
          child: Text(
            '₹1,000',
            textAlign: TextAlign.end,
            style: AppFonts.heading3,
          ),
        ),
      ],
    );
  }

  // Pay Button
  Widget _buildPayButton() {
    return ConstrainedBox(
      constraints: BoxConstraints(
        minWidth: double.infinity,
        minHeight: AppSizes.buttonHeight,
      ),
      child: ElevatedButton(
        onPressed: () {
          context.push(AppRoutesConstants.paymentReceiptPage);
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
          AppLocalizations.of(context)!.pay1000,
          style: AppFonts.button,
        ),
      ),
    );
  }

  // Footer Note
  Widget _buildFooterNote() {
    return Center(
      child: Text(
        AppLocalizations.of(context)!.securePaymentFlowDemoOnly,
        style: AppFonts.caption.copyWith(
          color: AppColors.textLight,
        ),
      ),
    );
  }
}