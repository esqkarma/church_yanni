import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppSizes {
  AppSizes._();

  static const _contentScale = 0.95;

  // Layout constraints in logical pixels
  static const double minTapTarget = 48;
  static const double minCardWidth = 132;
  static const double formMaxWidth = 440;
  static const double pageMaxWidth = 560;
  static const double dialogMaxWidth = 360;

  // Padding
  static double get paddingXS => 4.w * _contentScale;
  static double get paddingSM => 8.w * _contentScale;
  static double get paddingMD => 16.w * _contentScale;
  static double get paddingLG => 24.w * _contentScale;
  static double get paddingXL => 32.w * _contentScale;

  // Margins
  static double get marginXS => paddingXS;
  static double get marginSM => paddingSM;
  static double get marginMD => paddingMD;
  static double get marginLG => paddingLG;
  static double get marginXL => paddingXL;

  // Border Radius
  static double get radiusSM => 8.r;
  static double get radiusMD => 12.r;
  static double get radiusLG => 16.r;
  static double get radiusXL => 24.r;

  // Heights
  static double get buttonHeight => 50.h.clamp(minTapTarget, 64.0);
  static double get textFieldHeight => 52.h.clamp(minTapTarget, 64.0);
  static double get appBarHeight => 56.h.clamp(minTapTarget, 64.0);

  // Icon sizes
  static double get iconSM => 16.sp;
  static double get iconMD => 24.sp;
  static double get iconLG => 32.sp;
  static double get iconXL => 48.sp;

  // Font sizes
  static double get fontXS => 10.sp;
  static double get fontSM => 12.sp * _contentScale;
  static double get fontMD => 14.sp * _contentScale;
  static double get fontLG => 16.sp * _contentScale;
  static double get fontXL => 20.sp * _contentScale;
  static double get fontXXL => 24.sp * _contentScale;
  static double get fontHeading => 28.sp * _contentScale;

  // Component sizes
  static double get cardPadding => paddingMD;
  static double get bottomNavHeight => 70.h;
  static double get iconTileSize => 40.r;
  static double get avatarSize => 52.r;
  static double get memberTileWidth => 90.w.clamp(72.0, 108.0);
  static double get artworkMaxSize => 266.r.clamp(180.0, 300.0);
  static double get membershipQrSize => 184.r.clamp(140.0, 220.0);

  // Screen Percentage
  static double screenWidth(double percentage) => percentage.sw;
  static double screenHeight(double percentage) => percentage.sh;
}
