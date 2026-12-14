
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../../../core/theme/app_sizes.dart';

class MyFamilyPage extends StatelessWidget {
  const MyFamilyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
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

              _buildFamilyCard(),

              SizedBox(height: AppSizes.marginLG),

              _buildFamilyMembers(),

              SizedBox(height: AppSizes.marginLG),

              _buildHouseholdDetails(),

              SizedBox(height: AppSizes.marginLG),

              _buildRequestButton(),
            ],
          ),
        ),
      ),
    );
  }

  // Page Header
  Widget _buildHeader() {
    return Text(
      'My family',
      style: AppFonts.heading3.copyWith(
        fontWeight: FontWeight.w700,
      ),
    );
  }

  // Family Information Card
  Widget _buildFamilyCard() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppSizes.paddingMD),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppSizes.radiusLG),
        border: Border.all(
          color: AppColors.border,
          width: 0.8,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Karma House',
                  style: AppFonts.title.copyWith(
                    fontSize: AppSizes.fontMD,
                  ),
                ),

                SizedBox(height: 4.h),

                Text(
                  'Family ID FAM-0182 · Ward 04',
                  style: AppFonts.caption,
                ),
              ],
            ),
          ),

          Container(
            padding: EdgeInsets.symmetric(
              horizontal: AppSizes.paddingSM,
              vertical: AppSizes.paddingXS,
            ),
            decoration: BoxDecoration(
              color: AppColors.primaryLight.withValues(alpha: 0.09),
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: Text(
              'Active',
              style: AppFonts.caption.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Family Members
  Widget _buildFamilyMembers() {
    final members = [
      _FamilyMember(
        initials: 'VK',
        name: 'Vipin Karma',
        relationship: 'Head',
        dob: '26 Sep 2001',
      ),
      _FamilyMember(
        initials: 'AK',
        name: 'Anitha Karma',
        relationship: 'Parent',
        dob: '14 Feb 1975',
      ),
      _FamilyMember(
        initials: 'SK',
        name: 'Sanjay Karma',
        relationship: 'Sibling',
        dob: '08 Jun 2004',
      ),
    ];

    return Column(
      children: members.map((member) {
        return _buildMemberTile(member);
      }).toList(),
    );
  }

  Widget _buildMemberTile(_FamilyMember member) {
    return InkWell(
      onTap: () {
        // TODO: Navigate to member details
      },
      child: Container(
        padding: EdgeInsets.symmetric(
          vertical: AppSizes.paddingSM,
        ),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: AppColors.divider.withValues(alpha: 0.7),
              width: 0.8,
            ),
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 42.w,
              height: 42.w,
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(AppSizes.radiusMD),
              ),
              alignment: Alignment.center,
              child: Text(
                member.initials,
                style: AppFonts.title.copyWith(
                  color: AppColors.primary,
                  fontSize: AppSizes.fontMD,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),

            SizedBox(width: AppSizes.marginMD),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    member.name,
                    style: AppFonts.title.copyWith(
                      fontSize: AppSizes.fontMD,
                    ),
                  ),

                  SizedBox(height: 3.h),

                  Text(
                    '${member.relationship} · ${member.dob}',
                    style: AppFonts.caption.copyWith(
                      fontSize: AppSizes.fontXS,
                    ),
                  ),
                ],
              ),
            ),

            Icon(
              Icons.chevron_right_rounded,
              color: AppColors.textLight,
              size: AppSizes.iconSM,
            ),
          ],
        ),
      ),
    );
  }

  // Household Details
  Widget _buildHouseholdDetails() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Household details',
          style: AppFonts.title.copyWith(
            fontSize: AppSizes.fontMD,
            fontWeight: FontWeight.w700,
          ),
        ),

        SizedBox(height: AppSizes.marginSM),

        Container(
          width: double.infinity,
          padding: EdgeInsets.all(AppSizes.paddingMD),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(AppSizes.radiusLG),
            border: Border.all(
              color: AppColors.border,
              width: 0.8,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Address',
                style: AppFonts.title.copyWith(
                  fontSize: AppSizes.fontMD,
                ),
              ),

              SizedBox(height: 4.h),

              Text(
                'Kollam, Kerala · Current residential address',
                style: AppFonts.caption,
              ),
            ],
          ),
        ),
      ],
    );
  }

  // Request Profile Changes Button
  Widget _buildRequestButton() {
    return SizedBox(
      width: double.infinity,
      height: AppSizes.buttonHeight,
      child: ElevatedButton(
        onPressed: () {
          // TODO: Navigate to profile change request page
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSizes.radiusMD),
          ),
        ),
        child: Text(
          'Request profile changes',
          style: AppFonts.button.copyWith(
            fontSize: AppSizes.fontMD,
          ),
        ),
      ),
    );
  }
}

// Family Member Model
class _FamilyMember {
  final String initials;
  final String name;
  final String relationship;
  final String dob;

  const _FamilyMember({
    required this.initials,
    required this.name,
    required this.relationship,
    required this.dob,
  });
}
