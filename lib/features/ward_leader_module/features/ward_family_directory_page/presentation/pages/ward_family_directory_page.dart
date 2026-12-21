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
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(),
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

  // App Bar
  Widget _buildAppBar() {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSizes.paddingMD,
        vertical: AppSizes.paddingSM,
      ),
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border(
          bottom: BorderSide(
            color: AppColors.divider,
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
                  'Ward Family Directory',
                  style: AppFonts.title,
                ),
                SizedBox(height: AppSizes.marginXS),
                Text(
                  'St. Mary’s Parish · Member services',
                  style: AppFonts.caption,
                ),
              ],
            ),
          ),
          SizedBox(width: AppSizes.marginSM),
          GestureDetector(
            onTap: () {
              // TODO: Handle action
            },
            child: Container(
              padding: EdgeInsets.all(AppSizes.paddingSM),
              decoration: BoxDecoration(
                color: AppColors.background,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.upload_outlined,
                color: AppColors.textPrimary,
                size: AppSizes.iconMD,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Header
  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Assigned ward families',
          style: AppFonts.heading3,
        ),
        SizedBox(height: AppSizes.marginXS),
        Text(
          'Directory limited to Ward 04.',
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
          'Search families',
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
              hintText: 'House name or member name',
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
          details: '4 members · Active',
        ),
        _buildDivider(),
        _buildFamilyTile(
          houseName: 'Thomas Villa',
          details: '3 members · Active',
        ),
        _buildDivider(),
        _buildFamilyTile(
          houseName: 'Grace Cottage',
          details: '5 members · Residing abroad',
        ),
        _buildDivider(),
        _buildFamilyTile(
          houseName: 'Rose House',
          details: '2 members · Active',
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

  // Divider
  Widget _buildDivider() {
    return Divider(
      color: AppColors.divider,
      thickness: 1,
      height: 1,
    );
  }
}