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
      backgroundColor: AppColors.background,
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
      'Choose offering category',
      style: AppFonts.heading3,
    );
  }

  // Offering Type Dropdown
  Widget _buildOfferingTypeDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel('Offering type'),
        _buildDropdown(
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
        _buildLabel('Amount'),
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
              hintText: 'Enter amount in INR',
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
        _buildLabel('Currency'),
        _buildDropdown(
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

  // Reusable Label
  Widget _buildLabel(String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: AppSizes.paddingSM),
      child: Text(
        text,
        style: AppFonts.body.copyWith(
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  // Reusable Dropdown
  Widget _buildDropdown({
    required String? value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSizes.paddingMD,
      ),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppSizes.radiusMD),
        border: Border.all(color: AppColors.border),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          icon: Icon(
            Icons.keyboard_arrow_down_rounded,
            color: AppColors.textPrimary,
            size: AppSizes.iconMD,
          ),
          style: AppFonts.body,
          dropdownColor: AppColors.white,
          borderRadius: BorderRadius.circular(AppSizes.radiusMD),
          items: items.map((String item) {
            return DropdownMenuItem<String>(
              value: item,
              child: Text(
                item,
                style: AppFonts.body,
              ),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ),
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
        'Payment options include UPI, QR scan-and-pay, cards and net banking.',
        style: AppFonts.caption,
      ),
    );
  }

  // Continue Button
  Widget _buildContinueButton() {
    return SizedBox(
      width: double.infinity,
      height: AppSizes.buttonHeight,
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
          'Continue to Payment',
          style: AppFonts.button,
        ),
      ),
    );
  }
}