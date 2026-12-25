import 'package:church_user/core/app_routers/app_routes_constants.dart';
import 'package:church_user/core/language/l10n/generated/app_localizations.dart';
import 'package:church_user/core/theme/app_colors.dart';
import 'package:church_user/core/theme/app_fonts.dart';
import 'package:church_user/core/theme/app_sizes.dart';
import 'package:church_user/features/profile_page/presentation/widgets/menu_tile_widget.dart';
import 'package:church_user/shared/language_bloc/bloc/language_bloc.dart';
import 'package:church_user/shared/language_bloc/bloc/language_event.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class MenuWidget extends StatelessWidget {
  const MenuWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    const profile = AppRoutesConstants.profilePage;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _MenuGroup(
          items: [
            MenuTileWidget(
              icon: Icons.manage_accounts_outlined,
              title: l10n.personalInformation,
              onTap: () =>
                  context.push(profile + AppRoutesConstants.updateProfilePage),
            ),
            MenuTileWidget(
              icon: Icons.family_restroom_outlined,
              title: l10n.familyDetails,
              onTap: () =>
                  context.push(profile + AppRoutesConstants.familyDetailsPage),
            ),
          ],
        ),
        SizedBox(height: AppSizes.marginLG),
        Padding(
          padding: EdgeInsetsDirectional.only(start: AppSizes.paddingXS),
          child: Text(l10n.parish, style: AppFonts.title),
        ),
        SizedBox(height: AppSizes.marginSM),
        _MenuGroup(
          items: [
            MenuTileWidget(
              icon: Icons.menu_book_outlined,
              title: l10n.sacramentalRecords,
              onTap: () => context.push(
                profile + AppRoutesConstants.sacramentalTimelinePage,
              ),
            ),
            MenuTileWidget(
              icon: Icons.description_outlined,
              title: l10n.requestACertificate,
              onTap: () =>
                  context.push(AppRoutesConstants.certificateRequestPage),
            ),
            MenuTileWidget(
              icon: Icons.chat_bubble_outline_rounded,
              title: l10n.pastoralEnquiry2,
              onTap: () => context.push(AppRoutesConstants.pastoralEnquiryPage),
            ),
            MenuTileWidget(
              icon: Icons.place_outlined,
              title: l10n.familyVault,
              onTap: () =>
                  context.push(AppRoutesConstants.cemeteryFamilyVaultPage),
            ),
            MenuTileWidget(
              icon: Icons.poll_outlined,
              title: l10n.surveysElections,
              onTap: () =>
                  context.push(AppRoutesConstants.parishSurveyElectionPage),
            ),
          ],
        ),
        SizedBox(height: AppSizes.marginMD),
        _MenuGroup(
          items: [
            MenuTileWidget(
              icon: Icons.notifications_none_rounded,
              title: l10n.notifications,
              onTap: () =>
                  context.push(profile + AppRoutesConstants.notificationPage),
            ),
            MenuTileWidget(
              icon: Icons.translate_rounded,
              title: l10n.chooseLanguage,
              subtitle: Localizations.localeOf(context).languageCode == 'ml'
                  ? l10n.malayalam
                  : l10n.english,
              onTap: () => _chooseLanguage(context),
            ),
          ],
        ),
      ],
    );
  }

  Future<void> _chooseLanguage(BuildContext context) async {
    final currentLanguage = Localizations.localeOf(context).languageCode;
    final selection = await showModalBottomSheet<String>(
      context: context,
      builder: (sheetContext) {
        final l10n = AppLocalizations.of(sheetContext)!;
        return SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(AppSizes.paddingMD),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(l10n.chooseLanguage, style: AppFonts.heading3),
                SizedBox(height: AppSizes.marginSM),
                for (final (code, label) in [
                  ('en', l10n.english),
                  ('ml', l10n.malayalam),
                ])
                  ListTile(
                    title: Text(label),
                    selected: code == currentLanguage,
                    trailing: code == currentLanguage
                        ? const Icon(Icons.check_rounded)
                        : null,
                    onTap: () => Navigator.pop(sheetContext, code),
                  ),
              ],
            ),
          ),
        );
      },
    );
    if (context.mounted && selection != null && selection != currentLanguage) {
      context.read<LanguageBloc>().add(
        ChangeLanguageEvent(languageCode: selection),
      );
    }
  }
}

class _MenuGroup extends StatelessWidget {
  const _MenuGroup({required this.items});

  final List<Widget> items;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.radiusLG),
        side: const BorderSide(color: AppColors.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          for (var index = 0; index < items.length; index++) ...[
            if (index > 0)
              Divider(
                height: 1,
                indent: AppSizes.paddingMD,
                endIndent: AppSizes.paddingMD,
                color: AppColors.divider,
              ),
            items[index],
          ],
        ],
      ),
    );
  }
}
