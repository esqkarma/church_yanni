import 'package:church_user/core/app_routers/app_routes_constants.dart';
import 'package:church_user/features/authentication/presentation/pages/login_otp_page.dart';
import 'package:church_user/features/authentication/presentation/pages/login_page.dart';
import 'package:church_user/features/authentication/presentation/pages/registration_page.dart';
import 'package:church_user/features/blood_donors_page/presentation/pages/blood_donors_page.dart';
import 'package:church_user/features/calendar_page/presentation/pages/calendar_page.dart';
import 'package:church_user/features/family_details_page/presentation/pages/family_details_page.dart';
import 'package:church_user/features/home/presentation/pages/home_page.dart';
import 'package:church_user/features/media_page/presentation/pages/example_media_palyer.dart';
import 'package:church_user/features/media_page/presentation/pages/media_page.dart';
import 'package:church_user/features/notification_page/presentation/pages/notification_page.dart';
import 'package:church_user/features/payment_page/presentation/pages/pyament_page.dart';
import 'package:church_user/features/profile_page/presentation/pages/profile_page.dart';
import 'package:church_user/features/recoreded_media_page/presentation/pages/recorded_media_page.dart';
import 'package:church_user/features/sacramental_timeline_page/presentation/pages/sacramental_timeline_page.dart';
import 'package:church_user/features/update_profile_page/presentation/pages/update_profile_page.dart';
import 'package:church_user/shared/bottom_nav_bar/bottom_nav_bar.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class AppRouter {
  static GoRouter goRoute = GoRouter(
    initialLocation: AppRoutesConstants.login,
    routes: [
        GoRoute(path: AppRoutesConstants.recordedMediaPage,builder: (context,state){
          return RecordedSermonsPage();
        }),
StatefulShellRoute.indexedStack(
  builder: (context, state, navigationShell) => Scaffold(
   
    body: navigationShell,
    bottomNavigationBar: BottomNavBar(navigationShell: navigationShell),),
  branches: [

  

    StatefulShellBranch(routes: [

      GoRoute(
        path: AppRoutesConstants.homePage,
        builder: (context, state) {
          return HomePage();
        },
        routes: [
          GoRoute(path: AppRoutesConstants.notificationPage,
          builder: (context, state) => NotificationPage(),
          )
        ]
      
      ),
       
    ]),

 StatefulShellBranch(routes: [

      GoRoute(
        path: AppRoutesConstants.mediaPage,
        builder: (context, state) {
          return MediaPage();
        },
      ),
       
    ]),


      StatefulShellBranch(routes: [

      GoRoute(
        path: AppRoutesConstants.paymentPage,
        builder: (context, state) {
          return PaymentPage();
        },
      ),
       
    ]),
     StatefulShellBranch(routes: [

      GoRoute(
        path: AppRoutesConstants.calendarPage,
        builder: (context, state) {
          return CalendarPage();
        },
      ),
       
    ]),
     
      StatefulShellBranch(routes: [

      GoRoute(
        path: AppRoutesConstants.profilePage,
        builder: (context, state) {
          return ProfilePage();
        },

        routes: [
          GoRoute(
            path: AppRoutesConstants.familyDetailsPage,
            builder: (context,state){
              return MyFamilyPage();
            }
          ),
          GoRoute(
            path: AppRoutesConstants.sacramentalTimelinePage,
            builder: (context,state){
              return SacramentalRecordsPage();
            }
          )
        ]
      ),
       
    ]),
    
  ]),

    GoRoute(
        path: AppRoutesConstants.login,
        builder: (context, state) {
          return  ExampleMediaPalyer();
        },
      ),
        GoRoute(
        path: AppRoutesConstants.registrationPage,
        builder: (context, state) {
          return  FamilyRegistrationPage();
        },
      ),
      GoRoute(
        path: AppRoutesConstants.verifyNumberPage,
        builder: (context, state) {
          return  VerifyNumberPage();
        },
      ),
         GoRoute(
        path: AppRoutesConstants.bloodDonorsPage,
        builder: (context, state) {
          return  ParishBloodDonorsPage();
        },
      ),
    ],
  );
}
