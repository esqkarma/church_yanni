import 'package:church_user/shared/widgets/app_bar/app_bar.dart';
import 'package:church_user/shared/widgets/responsive_card_grid.dart';

import 'package:church_user/core/language/l10n/generated/app_localizations.dart';
import 'package:church_user/core/theme/app_colors.dart';
import 'package:church_user/core/theme/app_fonts.dart';
import 'package:church_user/core/theme/app_sizes.dart';
import 'package:material_ui/material_ui.dart';

enum SermonCategory { all, sundayService, spiritualFormation }

class SermonItem {
  final String title;
  final String subtitle;
  final SermonCategory category;

  const SermonItem({
    required this.title,
    required this.subtitle,
    required this.category,
  });
}

class RecordedVideoPage extends StatefulWidget {
  const RecordedVideoPage({super.key});

  @override
  State<RecordedVideoPage> createState() => _RecordedVideoPageState();
}

class _RecordedVideoPageState extends State<RecordedVideoPage> {
  final TextEditingController searchController = TextEditingController();

  final selectedCategory = ValueNotifier(SermonCategory.all);

  final ValueNotifier<String> searchQuery = ValueNotifier<String>('');

  // Sample content. Replace this list with your API response.
  List<SermonItem> get sermons => [
    SermonItem(
      title: AppLocalizations.of(context)!.sundayQurbana,
      subtitle: AppLocalizations.of(context)!.sundayServiceVideo,
      category: SermonCategory.sundayService,
    ),
    SermonItem(
      title: AppLocalizations.of(context)!.retreatTalk,
      subtitle: AppLocalizations.of(context)!.spiritualFormationVideo,
      category: SermonCategory.spiritualFormation,
    ),
    SermonItem(
      title: AppLocalizations.of(context)!.parishSermon,
      subtitle: AppLocalizations.of(context)!.sundayServiceVideo,
      category: SermonCategory.sundayService,
    ),
    SermonItem(
      title: AppLocalizations.of(context)!.faithFormation,
      subtitle: AppLocalizations.of(context)!.spiritualFormationVideo,
      category: SermonCategory.spiritualFormation,
    ),
  ];

  @override
  void dispose() {
    searchController.dispose();
    selectedCategory.dispose();
    searchQuery.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final categories = sermons
        .map((sermon) => sermon.category)
        .toSet()
        .toList();

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            AppAppBar.inline(
              title: l10n.recordedSermons,
              subtitle: l10n.memberServices,
              actionIcon: Icons.notifications_none_rounded,
            ),
            Expanded(
              child: CustomScrollView(
                slivers: [
                  SliverPadding(
                    padding: EdgeInsets.all(AppSizes.paddingMD),
                    sliver: SliverToBoxAdapter(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.recordedVideoArchive,
                            style: AppFonts.title.copyWith(
                              color: AppColors.textPrimary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          SizedBox(height: AppSizes.paddingMD),
                          _buildSearchField(l10n),
                          SizedBox(height: AppSizes.paddingMD),
                          _buildCategoryDropdown(l10n, categories),
                          SizedBox(height: AppSizes.paddingMD),
                        ],
                      ),
                    ),
                  ),
                  ValueListenableBuilder<String>(
                    valueListenable: searchQuery,
                    builder: (context, query, _) {
                      return ValueListenableBuilder<SermonCategory>(
                        valueListenable: selectedCategory,
                        builder: (context, category, _) {
                          final filteredSermons = sermons.where((sermon) {
                            final matchesSearch =
                                sermon.title.toLowerCase().contains(
                                  query.toLowerCase(),
                                ) ||
                                sermon.subtitle.toLowerCase().contains(
                                  query.toLowerCase(),
                                ) ||
                                _categoryLabel(
                                  l10n,
                                  sermon.category,
                                ).toLowerCase().contains(query.toLowerCase());

                            final matchesCategory =
                                category == SermonCategory.all ||
                                sermon.category == category;

                            return matchesSearch && matchesCategory;
                          }).toList();

                          if (filteredSermons.isEmpty) {
                            return SliverFillRemaining(
                              hasScrollBody: false,
                              child: Center(
                                child: Text(
                                  l10n.noSermonsFound,
                                  style: AppFonts.body.copyWith(
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              ),
                            );
                          }

                          return SliverPadding(
                            padding: EdgeInsets.fromLTRB(
                              AppSizes.paddingMD,
                              0,
                              AppSizes.paddingMD,
                              AppSizes.paddingMD,
                            ),
                            sliver: SliverToBoxAdapter(
                              child: ResponsiveCardGrid(
                                children: [
                                  for (final sermon in filteredSermons)
                                    _buildSermonCard(sermon),
                                ],
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchField(AppLocalizations l10n) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.search,
          style: AppFonts.bodySecondary.copyWith(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: AppSizes.paddingSM),
        TextField(
          controller: searchController,
          onChanged: (value) => searchQuery.value = value,
          style: AppFonts.body.copyWith(color: AppColors.textPrimary),
          decoration: InputDecoration(
            hintText: l10n.searchSermonsHint,
            hintStyle: AppFonts.caption.copyWith(
              color: AppColors.textSecondary,
            ),
            filled: true,
            fillColor: AppColors.white,
            contentPadding: EdgeInsets.symmetric(
              horizontal: AppSizes.paddingMD,
              vertical: AppSizes.paddingMD,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSizes.radiusMD),
              borderSide: BorderSide(
                color: AppColors.textSecondary.withValues(alpha: 0.2),
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSizes.radiusMD),
              borderSide: BorderSide(
                color: AppColors.textSecondary.withValues(alpha: 0.2),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSizes.radiusMD),
              borderSide: BorderSide(color: AppColors.primary),
            ),
          ),
        ),
      ],
    );
  }

  String _categoryLabel(AppLocalizations l10n, SermonCategory category) =>
      switch (category) {
        SermonCategory.all => l10n.allCategories,
        SermonCategory.sundayService => l10n.sundayService,
        SermonCategory.spiritualFormation => l10n.spiritualFormation,
      };

  Widget _buildCategoryDropdown(
    AppLocalizations l10n,
    List<SermonCategory> categories,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.category,
          style: AppFonts.bodySecondary.copyWith(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: AppSizes.paddingSM),
        ValueListenableBuilder<SermonCategory>(
          valueListenable: selectedCategory,
          builder: (context, selected, _) {
            return DropdownButtonFormField<SermonCategory>(
              initialValue: selected,
              isExpanded: true,
              itemHeight: null,
              icon: Icon(
                Icons.keyboard_arrow_down_rounded,
                color: AppColors.textPrimary,
              ),
              style: AppFonts.body.copyWith(color: AppColors.textPrimary),
              decoration: InputDecoration(
                filled: true,
                fillColor: AppColors.white,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: AppSizes.paddingMD,
                  vertical: AppSizes.paddingMD,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppSizes.radiusMD),
                  borderSide: BorderSide(
                    color: AppColors.textSecondary.withValues(alpha: 0.2),
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppSizes.radiusMD),
                  borderSide: BorderSide(
                    color: AppColors.textSecondary.withValues(alpha: 0.2),
                  ),
                ),
              ),
              items: [
                ...[SermonCategory.all, ...categories].map(
                  (category) => DropdownMenuItem<SermonCategory>(
                    value: category,
                    child: Text(_categoryLabel(l10n, category)),
                  ),
                ),
              ],
              onChanged: (value) {
                selectedCategory.value = value ?? SermonCategory.all;
              },
            );
          },
        ),
      ],
    );
  }

  Widget _buildSermonCard(SermonItem sermon) {
    return Material(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(AppSizes.radiusLG),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSizes.radiusLG),
        onTap: () {
          // TODO: Navigate to video player page.
        },
        child: Container(
          padding: EdgeInsets.all(AppSizes.paddingSM),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppSizes.radiusLG),
            border: Border.all(
              color: AppColors.textSecondary.withValues(alpha: 0.14),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AspectRatio(
                aspectRatio: 16 / 9,
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        AppColors.primary,
                        AppColors.primary.withValues(alpha: 0.55),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(AppSizes.radiusMD),
                  ),
                  child: Center(
                    child: Icon(
                      Icons.play_arrow_rounded,
                      color: AppColors.white,
                      size: AppSizes.iconXL,
                    ),
                  ),
                ),
              ),
              SizedBox(height: AppSizes.paddingSM),
              Text(
                sermon.title,
                style: AppFonts.body.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: AppSizes.marginXS),
              Text(
                sermon.subtitle,
                style: AppFonts.caption.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
