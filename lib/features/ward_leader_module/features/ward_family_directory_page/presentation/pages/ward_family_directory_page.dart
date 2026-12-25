import 'package:church_user/shared/widgets/app_bar/app_bar.dart';
import 'package:church_user/core/language/l10n/generated/app_localizations.dart';
import 'package:church_user/core/theme/app_colors.dart';
import 'package:church_user/core/theme/app_fonts.dart';
import 'package:church_user/core/theme/app_sizes.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';



class WardFamilyDirectoryPage extends StatefulWidget {
  const WardFamilyDirectoryPage({super.key});

  @override
  State<WardFamilyDirectoryPage> createState() =>
      _WardFamilyDirectoryPageState();
}

class _WardFamilyDirectoryPageState extends State<WardFamilyDirectoryPage> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppAppBar.inline(
              title: AppLocalizations.of(context)!.wardFamilyDirectory,
              subtitle: AppLocalizations.of(context)!.stMarySParishMemberServices,
              actionIcon: Icons.upload_outlined,
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSizes.paddingMD,
                  vertical: AppSizes.paddingMD,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeader(),
                    SizedBox(height: AppSizes.marginMD),
                    _buildSearchField(),
                    SizedBox(height: AppSizes.marginMD),
                    _buildFamilyList(),
                    SizedBox(height: AppSizes.marginMD),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Header
  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context)!.assignedWardFamilies,
          style: AppFonts.heading3,
        ),
        SizedBox(height: AppSizes.marginXS),
        Text(
          AppLocalizations.of(context)!.directoryLimitedToWard04,
          style: AppFonts.bodySecondary,
        ),
      ],
    );
  }

  // Search Field
  Widget _buildSearchField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context)!.searchFamilies,
          style: AppFonts.body.copyWith(
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: AppSizes.marginSM),
        Container(
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(AppSizes.radiusMD),
            border: Border.all(color: AppColors.border),
          ),
          child: TextField(
            controller: _searchController,
            style: AppFonts.body,
            decoration: InputDecoration(
              hintText: AppLocalizations.of(context)!.houseNameOrMemberName,
              hintStyle: AppFonts.bodySecondary.copyWith(
                color: AppColors.textLight,
              ),
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(
                horizontal: AppSizes.paddingMD,
                vertical: AppSizes.paddingMD,
              ),
            ),
          ),
        ),
      ],
    );
  }

  // Family List
  Widget _buildFamilyList() {
    return Column(
      children: [
        _buildFamilyTile(
          houseName: 'Karma House',
          details: AppLocalizations.of(context)!.label4MembersActive,
        ),
        const Divider(),
        _buildFamilyTile(
          houseName: 'Thomas Villa',
          details: AppLocalizations.of(context)!.label3MembersActive,
        ),
        const Divider(),
        _buildFamilyTile(
          houseName: 'Grace Cottage',
          details: AppLocalizations.of(context)!.label5MembersResidingAbroad,
        ),
        const Divider(),
        _buildFamilyTile(
          houseName: 'Rose House',
          details: AppLocalizations.of(context)!.label2MembersActive,
        ),
      ],
    );
  }

  // Individual Family Tile
  Widget _buildFamilyTile({
    required String houseName,
    required String details,
  }) {
    return InkWell(
      onTap: () {
        // TODO: Navigate to family details
      },
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: AppSizes.paddingMD),
        child: Row(
          children: [
            // Icon Container
            Container(
              padding: EdgeInsets.all(AppSizes.paddingSM),
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(AppSizes.radiusMD),
              ),
              child: Icon(
                Icons.home_outlined,
                color: AppColors.primary,
                size: AppSizes.iconMD,
              ),
            ),

            SizedBox(width: AppSizes.marginMD),

            // Text Details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    houseName,
                    style: AppFonts.body.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: AppSizes.marginXS),
                  Text(
                    details,
                    style: AppFonts.caption,
                  ),
                ],
              ),
            ),

            SizedBox(width: AppSizes.marginSM),

            Icon(
              Icons.chevron_right_rounded,
              color: AppColors.textLight,
              size: AppSizes.iconMD,
            ),
          ],
        ),
      ),
    );
  }

}