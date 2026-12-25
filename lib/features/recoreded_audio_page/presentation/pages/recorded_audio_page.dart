import 'package:church_user/shared/widgets/app_textfields/app_dropdown.dart';
import 'package:church_user/shared/widgets/app_bar/app_bar.dart';
import 'package:church_user/core/language/l10n/generated/app_localizations.dart';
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
            AppAppBar.inline(
              title: AppLocalizations.of(context)!.audioPrayerLibrary,
              subtitle: AppLocalizations.of(context)!.stMarySParishMemberServices,
              actionIcon: Icons.headphones_rounded,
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

  // Header
  Widget _buildHeader() {
    return Text(
      AppLocalizations.of(context)!.audioPrayersSermons,
      style: AppFonts.heading3,
    );
  }

  // Collection Dropdown
  Widget _buildCollectionDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context)!.collection,
          style: AppFonts.body.copyWith(
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: AppSizes.marginSM),
        AppDropdown(
          value: _selectedCollection,
          optionLabel: _optionLabel,
          items: [
            'Daily Prayers',
            'Rosary',
            'Novena',
            'Sermons',
          ],
          onChanged: (newValue) {
            setState(() {
              _selectedCollection = newValue;
            });
          },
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
            title: AppLocalizations.of(context)!.morningPrayer,
            duration: '08:42',
          ),
          const Divider(),
          _buildAudioTile(
            title: AppLocalizations.of(context)!.holyRosary,
            duration: '21:15',
          ),
          const Divider(),
          _buildAudioTile(
            title: AppLocalizations.of(context)!.stMarySNovena,
            duration: '14:30',
          ),
          const Divider(),
          _buildAudioTile(
            title: AppLocalizations.of(context)!.sundaySermon,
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
                    AppLocalizations.of(context)!.audioDuration(duration),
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

  String _optionLabel(String value) => switch (value) {
    "Daily Prayers" => AppLocalizations.of(context)!.dailyPrayers,
    "Rosary" => AppLocalizations.of(context)!.rosary,
    "Novena" => AppLocalizations.of(context)!.novena,
    "Sermons" => AppLocalizations.of(context)!.sermons,
    _ => value,
  };
}
