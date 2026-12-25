import 'package:church_user/shared/widgets/app_textfields/app_dropdown.dart';
import 'package:church_user/shared/widgets/app_textfields/app_field_label.dart';
import 'package:church_user/core/language/l10n/generated/app_localizations.dart';
import 'package:church_user/core/app_routers/app_routes_constants.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../../../core/theme/app_sizes.dart';

class ChooseOfferingCategoryPage extends StatefulWidget {
  const ChooseOfferingCategoryPage({super.key});

  @override
  State<ChooseOfferingCategoryPage> createState() =>
      _ChooseOfferingCategoryPageState();
}

class _ChooseOfferingCategoryPageState
    extends State<ChooseOfferingCategoryPage> {
  final TextEditingController _amountController = TextEditingController();

  String? _selectedOfferingType = 'Monthly / Annual Family Contributions';
  String? _selectedCurrency = 'INR ₹';

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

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
              SizedBox(height: AppSizes.marginLG),
              _buildOfferingTypeDropdown(),
              SizedBox(height: AppSizes.marginMD),
              _buildAmountField(),
              SizedBox(height: AppSizes.marginMD),
              _buildCurrencyDropdown(),
              SizedBox(height: AppSizes.marginMD),
              _buildInfoBanner(),
              SizedBox(height: AppSizes.marginLG),
              _buildContinueButton(),
            ],
          ),
        ),
      ),
    );
  }

  // Header
  Widget _buildHeader() {
    return Text(
      AppLocalizations.of(context)!.chooseOfferingCategory,
      style: AppFonts.heading3,
    );
  }

  // Offering Type Dropdown
  Widget _buildOfferingTypeDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppFieldLabel(AppLocalizations.of(context)!.offeringType),
        AppDropdown(
          optionLabel: _optionLabel,
          value: _selectedOfferingType,
          items: [
            'Monthly / Annual Family Contributions',
            'Parish Feast Fund',
            'Building Fund',
            'Charity & Outreach',
          ],
          onChanged: (newValue) {
            setState(() {
              _selectedOfferingType = newValue;
            });
          },
        ),
      ],
    );
  }

  // Amount Field
  Widget _buildAmountField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppFieldLabel(AppLocalizations.of(context)!.amount),
        Container(
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(AppSizes.radiusMD),
            border: Border.all(color: AppColors.border),
          ),
          child: TextField(
            controller: _amountController,
            keyboardType: TextInputType.number,
            style: AppFonts.body,
            decoration: InputDecoration(
              hintText: AppLocalizations.of(context)!.enterAmountInInr,
              hintStyle: AppFonts.bodySecondary.copyWith(
                color: AppColors.textLight,
              ),
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(
                horizontal: AppSizes.paddingMD,
                vertical: AppSizes.paddingMD,
              ),
            ),
          ),
        ),
      ],
    );
  }

  // Currency Dropdown
  Widget _buildCurrencyDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppFieldLabel(AppLocalizations.of(context)!.currency),
        AppDropdown(
          optionLabel: _optionLabel,
          value: _selectedCurrency,
          items: [
            'INR ₹',
            'USD \$',
            'EUR €',
          ],
          onChanged: (newValue) {
            setState(() {
              _selectedCurrency = newValue;
            });
          },
        ),
      ],
    );
  }

  // Info Banner
  Widget _buildInfoBanner() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppSizes.paddingMD),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppSizes.radiusMD),
        border: Border.all(color: AppColors.border),
      ),
      child: Text(
        AppLocalizations.of(context)!.paymentOptionsIncludeUpiQrScanAndPayCardsAndNetBanking,
        style: AppFonts.caption,
      ),
    );
  }

  // Continue Button
  Widget _buildContinueButton() {
    return ConstrainedBox(
      constraints: BoxConstraints(
        minWidth: double.infinity,
        minHeight: AppSizes.buttonHeight,
      ),
      child: ElevatedButton(
        onPressed: () {
          context.push(AppRoutesConstants.paymentCheckoutPage);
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
          AppLocalizations.of(context)!.continueToPayment,
          style: AppFonts.button,
        ),
      ),
    );
  }

  String _optionLabel(String value) => switch (value) {
    "Monthly / Annual Family Contributions" => AppLocalizations.of(context)!.monthlyAnnualFamilyContributions,
    "Parish Feast Fund" => AppLocalizations.of(context)!.parishFeastFund,
    "Building Fund" => AppLocalizations.of(context)!.buildingFund,
    "Charity & Outreach" => AppLocalizations.of(context)!.charityOutreach,
    _ => value,
  };
}
