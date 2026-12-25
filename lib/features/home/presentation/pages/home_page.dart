import 'package:church_user/core/language/l10n/generated/app_localizations.dart';
import 'package:church_user/core/theme/app_fonts.dart';
import 'package:church_user/core/theme/app_colors.dart';
import 'package:church_user/core/app_routers/app_routes_constants.dart';
import 'package:go_router/go_router.dart';
import 'package:church_user/shared/widgets/app_bar/app_bar.dart';
import 'package:church_user/core/theme/app_sizes.dart';
import 'package:church_user/features/home/presentation/widgets/home_hero.dart';
import 'package:church_user/features/home/presentation/widgets/home_quick_access.dart';
import 'package:church_user/features/home/presentation/widgets/home_upcoming_section.dart';
import 'package:material_ui/material_ui.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppAppBar(
        title: l10n.appName,
        titleStyle: AppFonts.title.copyWith(
          color: AppColors.primary,
          fontWeight: FontWeight.w700,
        ),
        showBackButton: false,
        actions: [
          IconButton(
            onPressed: () => context.push(
              AppRoutesConstants.homePage + AppRoutesConstants.notificationPage,
            ),
            tooltip: l10n.notifications,
            icon: const Icon(
              Icons.notifications_none_rounded,
              color: AppColors.primary,
            ),
          ),
        ],
      ),

      extendBody: true,
      body: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: EdgeInsets.all(AppSizes.paddingMD),
            sliver: SliverToBoxAdapter(
              child: Column(
                children: const [
                  HomeHero(userName: 'Vipin'),
                  HomeQuickAccessSection(),
                  HomeUpcomingEventsSection(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
