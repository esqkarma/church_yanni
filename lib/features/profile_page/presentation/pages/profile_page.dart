import 'package:church_user/core/app_routers/app_routes_constants.dart';
import 'package:church_user/core/language/l10n/generated/app_localizations.dart';
import 'package:church_user/core/theme/app_colors.dart';
import 'package:church_user/core/theme/app_fonts.dart';
import 'package:church_user/core/theme/app_sizes.dart';
import 'package:church_user/features/profile_page/presentation/widgets/menu_widget.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qr_flutter/qr_flutter.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  // Sample membership details until this screen is connected to the backend.
  static const String sampleQrData = 'SM2024001';
  static const String _memberName = 'Maria Thomas';

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            AppSizes.paddingMD,
            AppSizes.paddingMD,
            AppSizes.paddingMD,
            AppSizes.paddingLG,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: AppSizes.pageMaxWidth),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(l10n.profile, style: AppFonts.heading2),
                  SizedBox(height: AppSizes.marginMD),
                  _buildMembershipCard(context, l10n),
                  SizedBox(height: AppSizes.marginMD),
                  const MenuWidget(),
                  SizedBox(height: AppSizes.marginMD),
                  TextButton.icon(
                    onPressed: () => context.go(AppRoutesConstants.login),
                    icon: const Icon(Icons.logout_rounded),
                    label: Text(l10n.logout),
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.error,
                      minimumSize: const Size(0, AppSizes.minTapTarget),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMembershipCard(BuildContext context, AppLocalizations l10n) {
    final radius = BorderRadius.circular(AppSizes.radiusLG);
    const supportingColor = Color(0xFFD6EAED);

    return Material(
      color: AppColors.primaryDark,
      borderRadius: radius,
      clipBehavior: Clip.antiAlias,
      child: Ink(
        decoration: BoxDecoration(
          borderRadius: radius,
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.primaryDark, AppColors.primary],
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: EdgeInsets.all(AppSizes.paddingMD),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: AppSizes.avatarSize / 2,
                    backgroundColor: AppColors.white.withValues(alpha: 0.14),
                    foregroundColor: AppColors.white,
                    child: Icon(Icons.person_outline_rounded, size: AppSizes.iconLG),
                  ),
                  SizedBox(width: AppSizes.marginMD),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _memberName,
                          style: AppFonts.heading3.copyWith(
                            color: AppColors.white,
                          ),
                        ),
                        SizedBox(height: AppSizes.marginXS),
                        Text(
                          l10n.appName,
                          style: AppFonts.body.copyWith(color: supportingColor),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Divider(height: 1, color: AppColors.white.withValues(alpha: 0.2)),
            InkWell(
              onTap: () => _showQrDialog(context),
              child: Padding(
                padding: EdgeInsets.all(AppSizes.paddingMD),
                child: Row(
                  children: [
                    Icon(
                      Icons.qr_code_rounded,
                      color: AppColors.white,
                      size: AppSizes.iconMD,
                    ),
                    SizedBox(width: AppSizes.marginSM),
                    Expanded(
                      flex: 2,
                      child: Text(
                        l10n.memberIdWithValue(sampleQrData),
                        style: AppFonts.caption.copyWith(
                          color: supportingColor,
                        ),
                      ),
                    ),
                    SizedBox(width: AppSizes.marginSM),
                    Flexible(
                      child: Text(
                        l10n.viewQr,
                        textAlign: TextAlign.end,
                        style: AppFonts.body.copyWith(
                          color: AppColors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const Icon(
                      Icons.chevron_right_rounded,
                      color: AppColors.white,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showQrDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        final l10n = AppLocalizations.of(dialogContext)!;
        return Dialog(
          backgroundColor: AppColors.white,
          insetPadding: EdgeInsets.symmetric(
            horizontal: AppSizes.paddingLG,
            vertical: AppSizes.paddingMD,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSizes.radiusLG),
          ),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: AppSizes.dialogMaxWidth),
            child: SingleChildScrollView(
              padding: EdgeInsets.all(AppSizes.paddingMD),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          l10n.membershipQr,
                          style: AppFonts.heading3,
                        ),
                      ),
                      IconButton(
                        tooltip: MaterialLocalizations.of(dialogContext)
                            .closeButtonTooltip,
                        onPressed: () => Navigator.pop(dialogContext),
                        icon: const Icon(Icons.close),
                      ),
                    ],
                  ),
                  SizedBox(height: AppSizes.marginSM),
                  Text(_memberName, style: AppFonts.title),
                  SizedBox(height: AppSizes.marginMD),
                  QrImageView(
                    data: sampleQrData,
                    size: AppSizes.membershipQrSize,
                    padding: EdgeInsets.all(AppSizes.paddingSM),
                    backgroundColor: AppColors.white,
                  ),
                  SizedBox(height: AppSizes.marginSM),
                  Text(
                    l10n.memberIdWithValue(sampleQrData),
                    textAlign: TextAlign.center,
                    style: AppFonts.body,
                  ),
                  SizedBox(height: AppSizes.marginXS),
                  Text(
                    l10n.showThisQrCodeForMembershipVerification,
                    textAlign: TextAlign.center,
                    style: AppFonts.caption,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
