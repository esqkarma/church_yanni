
import 'package:church_user/core/theme/app_sizes.dart';
import 'package:church_user/features/home/presentation/widgets/home_app_bar.dart';
import 'package:church_user/features/home/presentation/widgets/home_hero.dart';
import 'package:church_user/features/home/presentation/widgets/home_quick_access.dart';
import 'package:church_user/features/home/presentation/widgets/home_upcoming_section.dart';
import 'package:material_ui/material_ui.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const HomeAppBar(),
    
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
