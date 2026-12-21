

import 'package:church_user/core/app_routers/app_routes_constants.dart';
import 'package:church_user/features/profile_page/presentation/widgets/menu_tile_widget.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class MenuWidget extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        MenuTileWidget(
          icon: Icons.person_outline,
          title: 'Personal Information',
          subtitle: 'Manage your personal details',
          onTap: (){
            context.push(AppRoutesConstants.profilePage+AppRoutesConstants.updateProfilePage);
          },
        ),

        MenuTileWidget(
          icon: Icons.family_restroom_outlined,
          title: 'Family Details',
          subtitle: 'View your family members',
          onTap:(){
            context.push(AppRoutesConstants.profilePage+AppRoutesConstants.familyDetailsPage);
          }
        ),
        MenuTileWidget(
          icon: Icons.group_sharp,
          title: 'survey & elections',
          subtitle: 'View recent suverys and elections ',
          onTap:(){
            context.push(AppRoutesConstants.parishSurveyElectionPage);
          }
        ),
         MenuTileWidget(
          icon: Icons.family_restroom_outlined,
          title: 'Sacramental Records ',
          subtitle: 'View your Sacramental Records ',
          onTap:(){
            context.push(AppRoutesConstants.profilePage+AppRoutesConstants.sacramentalTimelinePage);
          }
        ),

        MenuTileWidget(
          icon: Icons.volunteer_activism_outlined,
          title: 'request certificate',
          subtitle: 'request for a certificate',
          onTap: (){
            context.push(AppRoutesConstants.certificateRequestPage);
          },
        ),
        MenuTileWidget(
          icon: Icons.volunteer_activism_outlined,
          title: 'pastoral enquiry',
          subtitle: "enquire pastor's availability",
          onTap: (){
            context.push(AppRoutesConstants.pastoralEnquiryPage);
          },
        ),
        MenuTileWidget(
          icon: Icons.volunteer_activism_outlined,
          title: 'Family Vault ',
          subtitle: "Check cemetery family vault service",
          onTap: (){
            context.push(AppRoutesConstants.cemeteryFamilyVaultPage);
          },
        ),

        MenuTileWidget(
          icon: Icons.notifications_none_rounded,
          title: 'Notifications',
          subtitle: 'Manage notification preferences',
          onTap: (){},
        ),

        MenuTileWidget(
          icon: Icons.settings_outlined,
          title: 'Settings',
          subtitle: 'Language and app preferences',
          onTap:(){},
        ),
      ],
    );
  ;
  }
}

