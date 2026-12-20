import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppSizes {
  AppSizes._();

  // Padding
  static double get paddingXS => 4.w;
  static double get paddingSM => 8.w;
  static double get paddingMD => 16.w;
  static double get paddingLG => 24.w;
  static double get paddingXL => 32.w;

  // Margins
  static double get marginXS => 4.w;
  static double get marginSM => 8.w;
  static double get marginMD => 16.w;
  static double get marginLG => 24.w;
  static double get marginXL => 32.w;

  // Border Radius
  static double get radiusSM => 8.r;
  static double get radiusMD => 12.r;
  static double get radiusLG => 16.r;
  static double get radiusXL => 24.r;

  // Heights
  static double get buttonHeight => 50.h;
  static double get textFieldHeight => 52.h;
  static double get appBarHeight => 56.h;

  // Icon sizes
  static double get iconSM => 16.sp;
  static double get iconMD => 24.sp;
  static double get iconLG => 32.sp;
  static double get iconXL => 48.sp;

  // Font sizes
  static double get fontXS => 10.sp;
  static double get fontSM => 12.sp;
  static double get fontMD => 14.sp;
  static double get fontLG => 16.sp;
  static double get fontXL => 20.sp;
  static double get fontXXL => 24.sp;
  static double get fontHeading => 28.sp;

  // Component sizes
  static double get cardPadding => 16.w;
  static double get bottomNavHeight => 70.h;

  // Screen Percentage
static double screenWidth(double percentage) => percentage.sw;
static double screenHeight(double percentage) => percentage.sh;
}