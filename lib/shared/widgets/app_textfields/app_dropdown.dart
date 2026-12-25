import 'package:church_user/core/theme/app_colors.dart';
import 'package:church_user/core/theme/app_fonts.dart';
import 'package:church_user/core/theme/app_sizes.dart';
import 'package:material_ui/material_ui.dart';

class AppDropdown extends StatelessWidget {
  const AppDropdown({
    super.key,
    required this.value,
    required this.items,
    required this.onChanged,
    this.optionLabel,
  });

  final String? value;
  final List<String> items;
  final ValueChanged<String?> onChanged;
  final String Function(String)? optionLabel;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: AppSizes.paddingMD),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppSizes.radiusMD),
        border: Border.all(color: AppColors.border),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          itemHeight: null,
          icon: Icon(
            Icons.keyboard_arrow_down_rounded,
            color: AppColors.textPrimary,
            size: AppSizes.iconMD,
          ),
          style: AppFonts.body,
          dropdownColor: AppColors.white,
          borderRadius: BorderRadius.circular(AppSizes.radiusMD),
          items: [
            for (final item in items)
              DropdownMenuItem(
                value: item,
                child: Text(
                  optionLabel?.call(item) ?? item,
                  style: AppFonts.body,
                ),
              ),
          ],
          onChanged: onChanged,
        ),
      ),
    );
  }
}
