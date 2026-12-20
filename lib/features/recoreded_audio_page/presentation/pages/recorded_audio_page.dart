import 'package:church_user/core/app_routers/app_routes_constants.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../../../core/theme/app_sizes.dart';

class RecordedAudioPage extends StatefulWidget {
  const RecordedAudioPage({super.key});

  @override
  State<RecordedAudioPage> createState() => _RecordedAudioPageState();
}

class _RecordedAudioPageState extends State<RecordedAudioPage> {
  // Sample dropdown state
  String? _selectedCollection = 'Daily Prayers';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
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
                    SizedBox(height: AppSizes.marginLG),
                    _buildCollectionDropdown(),
                    SizedBox(height: AppSizes.marginLG),
                    _buildAudioList(),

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
                  'Audio Prayer Library',
                  style: AppFonts.title,
                ),
                SizedBox(height: 2.h),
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
          
            },
            child: Container(
              padding: EdgeInsets.all(AppSizes.paddingSM),
              decoration: BoxDecoration(
                color: AppColors.background,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.headphones_rounded,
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
    return Text(
      'Audio prayers & sermons',
      style: AppFonts.heading3,
    );
  }

  // Collection Dropdown
  Widget _buildCollectionDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Collection',
          style: AppFonts.body.copyWith(
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: AppSizes.marginSM),
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: AppSizes.paddingMD,
          ),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(AppSizes.radiusMD),
            border: Border.all(color: AppColors.border),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: _selectedCollection,
              isExpanded: true,
              icon: Icon(
                Icons.keyboard_arrow_down_rounded,
                color: AppColors.textPrimary,
                size: AppSizes.iconMD,
              ),
              style: AppFonts.body,
              dropdownColor: AppColors.white,
              borderRadius: BorderRadius.circular(AppSizes.radiusMD),
              items: [
                'Daily Prayers',
                'Rosary',
                'Novena',
                'Sermons',
              ].map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(
                    value,
                    style: AppFonts.body,
                  ),
                );
              }).toList(),
              onChanged: (newValue) {
                setState(() {
                  _selectedCollection = newValue;
                });
              },
            ),
          ),
        ),
      ],
    );
  }

  // Audio List
  Widget _buildAudioList() {
    return GestureDetector(
      onTap: (){
        context.push(AppRoutesConstants.audioPlayerScreen);
      },
      child: Column(
        children: [
          _buildAudioTile(
            title: 'Morning Prayer',
            duration: '08:42',
          ),
          _buildDivider(),
          _buildAudioTile(
            title: 'Holy Rosary',
            duration: '21:15',
          ),
          _buildDivider(),
          _buildAudioTile(
            title: 'St. Mary’s Novena',
            duration: '14:30',
          ),
          _buildDivider(),
          _buildAudioTile(
            title: 'Sunday Sermon',
            duration: '32:08',
          ),
        ],
      ),
    );
  }

  // Individual Audio Tile
  Widget _buildAudioTile({
    required String title,
    required String duration,
  }) {
    return InkWell(
      onTap: () {
         context.push(AppRoutesConstants.audioPlayerScreen);
      },
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: AppSizes.paddingMD),
        child: Row(
          children: [
            // Left Icon Container
            Container(
              padding: EdgeInsets.all(AppSizes.paddingSM),
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(AppSizes.radiusMD),
              ),
              child: Icon(
                Icons.music_note_rounded,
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
                    title,
                    style: AppFonts.title.copyWith(
                      fontSize: AppSizes.fontMD,
                    ),
                  ),
                  SizedBox(height: AppSizes.marginXS),
                  Text(
                    '$duration · Audio',
                    style: AppFonts.caption,
                  ),
                ],
              ),
            ),

            SizedBox(width: AppSizes.marginSM),

            // Play Button
            GestureDetector(
              onTap: () {
              
              },
              child: Container(
                padding: EdgeInsets.all(AppSizes.paddingSM),
                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(AppSizes.radiusSM),
                ),
                child: Icon(
                  Icons.play_arrow_rounded,
                  color: AppColors.primary,
                  size: AppSizes.iconMD,
                ),
              ),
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