
import 'package:church_user/core/language/l10n/generated/app_localizations.dart';
import 'package:church_user/core/theme/app_colors.dart';
import 'package:church_user/core/theme/app_fonts.dart';
import 'package:church_user/core/theme/app_sizes.dart';
import 'package:material_ui/material_ui.dart';

class SermonItem {
  final String title;
  final String subtitle;
  final String category;

  const SermonItem({
    required this.title,
    required this.subtitle,
    required this.category,
  });
}

class RecordedSermonsPage extends StatefulWidget {
  const RecordedSermonsPage({super.key});

  @override
  State<RecordedSermonsPage> createState() =>
      _RecordedSermonsPageState();
}

class _RecordedSermonsPageState extends State<RecordedSermonsPage> {
  final TextEditingController searchController =
      TextEditingController();

  final ValueNotifier<String> selectedCategory =
      ValueNotifier<String>('');

  final ValueNotifier<String> searchQuery =
      ValueNotifier<String>('');

  // Sample content. Replace this list with your API response.
  final List<SermonItem> sermons = const [
    SermonItem(
      title: 'Sunday Qurbana',
      subtitle: 'Sunday Service · Video',
      category: 'Sunday Service',
    ),
    SermonItem(
      title: 'Retreat Talk',
      subtitle: 'Spiritual Formation · Video',
      category: 'Spiritual Formation',
    ),
    SermonItem(
      title: 'Parish Sermon',
      subtitle: 'Sunday Service · Video',
      category: 'Sunday Service',
    ),
    SermonItem(
      title: 'Faith Formation',
      subtitle: 'Spiritual Formation · Video',
      category: 'Spiritual Formation',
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
            _buildHeader(l10n),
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
                          _buildCategoryDropdown(
                            l10n,
                            categories,
                          ),
                          SizedBox(height: AppSizes.paddingMD),
                        ],
                      ),
                    ),
                  ),
                  ValueListenableBuilder<String>(
                    valueListenable: searchQuery,
                    builder: (context, query, _) {
                      return ValueListenableBuilder<String>(
                        valueListenable: selectedCategory,
                        builder: (context, category, _) {
                          final filteredSermons =
                              sermons.where((sermon) {
                            final matchesSearch =
                                sermon.title
                                        .toLowerCase()
                                        .contains(query.toLowerCase()) ||
                                    sermon.subtitle
                                        .toLowerCase()
                                        .contains(query.toLowerCase()) ||
                                    sermon.category
                                        .toLowerCase()
                                        .contains(query.toLowerCase());

                            final matchesCategory =
                                category.isEmpty ||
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
                            sliver: SliverGrid(
                              delegate: SliverChildBuilderDelegate(
                                (context, index) {
                                  return _buildSermonCard(
                                    filteredSermons[index],
                                  );
                                },
                                childCount: filteredSermons.length,
                              ),
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 12,
                                mainAxisSpacing: 12,
                                childAspectRatio: 0.76,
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

  Widget _buildHeader(AppLocalizations l10n) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSizes.paddingMD,
        vertical: AppSizes.paddingSM,
      ),
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border(
          bottom: BorderSide(
            color: AppColors.textSecondary.withValues(alpha: 0.12),
          ),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.recordedSermons,
                  style: AppFonts.title.copyWith(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 3),
                Text(
                  "St. Mary's Parish · Member services",
                  style: AppFonts.caption.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.05),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.notifications_none_rounded,
              color: AppColors.primary,
              size: 21,
            ),
          ),
        ],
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
          style: AppFonts.body.copyWith(
            color: AppColors.textPrimary,
          ),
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
              borderSide: BorderSide(
                color: AppColors.primary,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCategoryDropdown(
    AppLocalizations l10n,
    List<String> categories,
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
        ValueListenableBuilder<String>(
          valueListenable: selectedCategory,
          builder: (context, selected, _) {
            return DropdownButtonFormField<String>(
              initialValue: selected,
              isExpanded: true,
              icon: Icon(
                Icons.keyboard_arrow_down_rounded,
                color: AppColors.textPrimary,
              ),
              style: AppFonts.body.copyWith(
                color: AppColors.textPrimary,
              ),
              decoration: InputDecoration(
                filled: true,
                fillColor: AppColors.white,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: AppSizes.paddingMD,
                  vertical: AppSizes.paddingMD,
                ),
                border: OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(AppSizes.radiusMD),
                  borderSide: BorderSide(
                    color: AppColors.textSecondary
                        .withValues(alpha: 0.2),
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(AppSizes.radiusMD),
                  borderSide: BorderSide(
                    color: AppColors.textSecondary
                        .withValues(alpha: 0.2),
                  ),
                ),
              ),
              items: [
                DropdownMenuItem<String>(
                  value: '',
                  child: Text(l10n.allCategories),
                ),
                ...categories.map(
                  (category) => DropdownMenuItem<String>(
                    value: category,
                    child: Text(category),
                  ),
                ),
              ],
              onChanged: (value) {
                selectedCategory.value = value ?? '';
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
              Expanded(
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
                    borderRadius: BorderRadius.circular(
                      AppSizes.radiusMD,
                    ),
                  ),
                  child: Center(
                    child: Icon(
                      Icons.play_arrow_rounded,
                      color: AppColors.white,
                      size: 42,
                    ),
                  ),
                ),
              ),
              SizedBox(height: AppSizes.paddingSM),
              Text(
                sermon.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppFonts.body.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 4),
              Text(
                sermon.subtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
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
