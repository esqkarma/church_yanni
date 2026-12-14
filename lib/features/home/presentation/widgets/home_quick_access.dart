
import 'package:church_user/core/app_routers/app_routes_constants.dart';
import 'package:church_user/core/language/l10n/generated/app_localizations.dart';
import 'package:church_user/core/theme/app_colors.dart';
import 'package:church_user/core/theme/app_fonts.dart';
import 'package:church_user/core/theme/app_sizes.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class HomeQuickAccessSection extends StatelessWidget {
  const HomeQuickAccessSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final items = [
      (
        l10n.digitalMemberId,
        l10n.qrMembershipCard,
        Icons.qr_code_2_rounded,
        const Color(0xFFEAF0FC),
        AppColors.primary,
      ),
      (
        l10n.offeringsPay,
        l10n.duesContributions,
        Icons.currency_rupee_rounded,
        const Color(0xFFFFF2E8),
        const Color(0xFFB7791F),
      ),
      (
        l10n.massIntentionBooking,
        l10n.rememberInPrayer,
        Icons.add,
        const Color(0xFFF0EDFF),
        const Color(0xFF6554B8),
      ),
      (
        l10n.facilityRental,
        l10n.bookHallsItems,
        Icons.home_outlined,
        const Color(0xFFEAF4F5),
        AppColors.primary,
      ),
      (
        l10n.prayerRequests,
        l10n.sharePrayerIntention,
        Icons.volunteer_activism_outlined,
        const Color(0xFFFFF0E9),
        AppColors.secondary,
      ),
      (
        l10n.certificateRequest,
        l10n.applyCertificates,
        Icons.receipt_long_outlined,
        const Color(0xFFEAF0FC),
        AppColors.primary,
      ),
    ];

    final navigations = [
context.push(AppRoutesConstants.bloodDonorsPage)

    ];

    return Padding(
      padding: EdgeInsets.only(top: AppSizes.marginLG),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.quickAccess,
            style: AppFonts.heading3,
          ),

          SizedBox(height: AppSizes.marginSM),

GridView.builder(
  shrinkWrap: true,
  physics: const NeverScrollableScrollPhysics(),
  itemCount: items.length,
  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 2,
    crossAxisSpacing: AppSizes.marginSM,
    mainAxisSpacing: AppSizes.marginSM,
    childAspectRatio: 1.25,
  ),
  itemBuilder: (context, index) {
    final item = items[index];

    return InkWell(
      borderRadius: BorderRadius.circular(AppSizes.radiusLG),
      onTap: () {
        navigations[index];
      },
      child: Container(
        padding: EdgeInsets.all(AppSizes.paddingSM),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppSizes.radiusLG),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.all(AppSizes.paddingSM),
              decoration: BoxDecoration(
                color: item.$4,
                borderRadius: BorderRadius.circular(AppSizes.radiusMD),
              ),
              child: Icon(
                item.$3,
                color: item.$5,
                size: AppSizes.iconMD,
              ),
            ),

            SizedBox(height: AppSizes.marginXS),

            Flexible(
              child: Text(
                item.$1,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: AppFonts.body.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: AppSizes.fontSM,
                ),
              ),
            ),

            Flexible(
              child: Text(
                item.$2,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: AppFonts.caption.copyWith(
                  fontSize: AppSizes.fontXS,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  },
),

      
        ],
      ),
    );
  }
}
