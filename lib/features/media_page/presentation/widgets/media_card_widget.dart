import 'package:church_user/core/theme/app_colors.dart';
import 'package:church_user/core/theme/app_sizes.dart';
import 'package:flutter/widgets.dart';

class MediaCardWidget extends StatelessWidget {
  final Widget child;
  const new({super.key,required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppSizes.paddingMD),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppSizes.radiusLG),
        border: Border.all(
          color: AppColors.border,
          width: 0.8,
        ),
      ),
      child: child,
    );
  }
}