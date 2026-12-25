import 'package:church_user/core/app_routers/app_routes_constants.dart';
import 'package:church_user/features/authentication/presentation/pages/login_otp_page.dart';
import 'package:church_user/features/authentication/presentation/pages/login_page.dart';
import 'package:church_user/features/authentication/presentation/pages/registration_page.dart';
import 'package:church_user/features/blood_donors_page/presentation/pages/blood_donors_page.dart';
import 'package:church_user/features/calendar_page/presentation/pages/calendar_page.dart';
import 'package:church_user/features/cemetery_family_vault_page/presentation/pages/cemetery_family_vault_page.dart';
import 'package:church_user/features/certificate_request_page/presentation/pages/certificate_request_page.dart';
import 'package:church_user/features/event_details_registration_page/presentation/pages/event_details_registration_page.dart';
import 'package:church_user/features/facility_booking_details_page/presentation/pages/facility_booking_details_page.dart';
import 'package:church_user/features/facility_booking_page/presentation/pages/facility_booking_page.dart';
import 'package:church_user/features/facility_rental_catalogue_page/presentation/pages/facility_rental_catelogue_page.dart';
import 'package:church_user/features/family_details_page/presentation/pages/family_details_page.dart';
import 'package:church_user/features/family_subscription_page/presentation/pages/family_subscription_page.dart';
import 'package:church_user/features/holy_mass_intention_page/presentation/pages/holy_mass_intention_page.dart';
import 'package:church_user/features/home/presentation/pages/home_page.dart';
import 'package:church_user/features/media_page/presentation/bloc/media_player_bloc.dart';
import 'package:church_user/features/media_page/presentation/bloc/media_player_event.dart';
import 'package:church_user/features/media_page/presentation/pages/media_page.dart';
import 'package:church_user/features/media_page/presentation/widgets/media_full_screen.dart';
import 'package:church_user/features/my_certificate_page/presentation/pages/my_certificate_page.dart';
import 'package:church_user/features/my_prayer_request_page/presentation/pages/my_prayer_requests.dart';
import 'package:church_user/features/notification_page/presentation/pages/notification_page.dart';
import 'package:church_user/features/offering_page/presentation/pages/offering_page.dart';
import 'package:church_user/features/parish_survey_election_page/presentation/pages/parish_survey_election_page.dart';
import 'package:church_user/features/pastoral_enquiry_page/presentation/pages/pastoral_enquiry_page.dart';
import 'package:church_user/features/payment_checkout_page/presentation/pages/pyament_checkout_page.dart';
import 'package:church_user/features/payment_page/presentation/pages/pyament_page.dart';
import 'package:church_user/features/payment_reciept_page/presentation/pages/pyament_reciept_page.dart';
import 'package:church_user/features/prayer_request_page/presentation/pages/prayer_request_page.dart';
import 'package:church_user/features/profile_page/presentation/pages/profile_page.dart';
import 'package:church_user/features/recoreded_audio_page/presentation/pages/recorded_audio_page.dart';
import 'package:church_user/features/submitted_pastoral_enquiry_page/presentation/pages/submitted_pastoral_enquiry_page.dart.dart';
import 'package:church_user/features/ward_leader_module/features/ward_announcement_page/presentation/pages/ward_announcement_page.dart';
import 'package:church_user/features/ward_leader_module/features/ward_family_directory_page/presentation/pages/ward_family_directory_page.dart';
import 'package:church_user/features/ward_leader_module/features/ward_family_visit_log_page/presentation/pages/ward_family_visit_log_page.dart';
import 'package:church_user/features/ward_leader_module/features/ward_leader_dashboard/presentation/pages/ward_leader_dashboard.dart';
import 'package:church_user/features/ward_leader_module/features/ward_offiline_cash_collection_page/presentation/pages/ward_offiline_cash_collection_page.dart';
import 'package:church_user/features/ward_leader_module/features/ward_prayer_meeting_attendance_page/presentation/pages/ward_prayer_meeting_attendance_page.dart';
import 'package:church_user/features/ward_leader_module/features/ward_recent_cash_collections_page/presentation/pages/ward_recent_cash_collections_page.dart';
import 'package:church_user/features/ward_leader_module/features/ward_recent_family_visit_page/presentation/pages/ward_recent_family_visit_page.dart';
import 'package:church_user/shared/audio_player/player_screen.dart';
import 'package:church_user/features/recoreded_video_page/presentation/pages/recorded_video_page.dart';
import 'package:church_user/features/sacramental_timeline_page/presentation/pages/sacramental_timeline_page.dart';
import 'package:church_user/features/update_profile_page/presentation/pages/update_profile_page.dart';
import 'package:church_user/shared/widgets/bottom_nav_bar/bottom_nav_bar.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visibility_detector/visibility_detector.dart';

class AppRouter {
  static GoRouter goRoute = GoRouter(
    initialLocation: AppRoutesConstants.login,
    routes: [
      GoRoute(path: AppRoutesConstants.audioPlayerScreen,builder: (context,state){
          return AudioPlayerPage();
        }),
      GoRoute(path: AppRoutesConstants.paymentCheckoutPage,builder: (context,state){
          return PaymentCheckoutPage();
        }),
      GoRoute(path: AppRoutesConstants.paymentReceiptPage,builder: (context,state){
          return PaymentReceiptPage();
        }),
      GoRoute(path: AppRoutesConstants.prayerRequestPage,builder: (context,state){
          return PrayerRequestPage();
        }),
      GoRoute(path: AppRoutesConstants.holyMassIntentionPage,builder: (context,state){
          return HolyMassIntentionPage();
        }),
      GoRoute(path: AppRoutesConstants.myPrayerRequestsPage,builder: (context,state){
          return MyPrayerRequestsPage();
        }),
      GoRoute(path: AppRoutesConstants.facilityRentalCataloguePage,builder: (context,state){
          return FacilityRentalCataloguePage();
        }),
      GoRoute(path: AppRoutesConstants.facilityBookingPage,builder: (context,state){
          return FacilityBookingPage();
        }),
      GoRoute(path: AppRoutesConstants.bookingDetailsPage,builder: (context,state){
          return BookingDetailsPage();
        }),
      GoRoute(path: AppRoutesConstants.eventDetailsRegistrationPage,builder: (context,state){
          return EventDetailsRegistrationPage();
        }),
      GoRoute(path: AppRoutesConstants.certificateRequestPage,builder: (context,state){
          return CertificateRequestPage();
        }),
      GoRoute(path: AppRoutesConstants.myCertificatesPage,builder: (context,state){
          return MyCertificatesPage();
        }),
      GoRoute(path: AppRoutesConstants.pastoralEnquiryPage,builder: (context,state){
          return PastoralEnquiryPage();
        }),
      GoRoute(path: AppRoutesConstants.submittedPastoralEnquiriesPage,builder: (context,state){
          return SubmittedPastoralEnquiriesPage();
        }),
      GoRoute(path: AppRoutesConstants.cemeteryFamilyVaultPage,builder: (context,state){
          return CemeteryFamilyVaultPage();
        }),
      GoRoute(path: AppRoutesConstants.parishSurveyElectionPage,builder: (context,state){
          return ParishSurveyElectionPage();
        }),

        ///WARD LEADER DASHBOARD
      GoRoute(path: AppRoutesConstants.wardLeaderDashboardPage,builder: (context,state){
          return WardDashboardPage();
        }),
      GoRoute(path: AppRoutesConstants.wardFamilyDirectoryPage,builder: (context,state){
          return WardFamilyDirectoryPage();
        }),
      GoRoute(path: AppRoutesConstants.prayerMeetingAttendancePage,builder: (context,state){
          return PrayerMeetingAttendancePage();
        }),
      GoRoute(path: AppRoutesConstants.wardAnnouncementsPage,builder: (context,state){
          return WardAnnouncementsPage();
        }),
      GoRoute(path: AppRoutesConstants.familyVisitLogPage,builder: (context,state){
          return FamilyVisitLogPage();
        }),
      GoRoute(path: AppRoutesConstants.recentVisitsPage,builder: (context,state){
          return RecentVisitsPage();
        }),
      GoRoute(path: AppRoutesConstants.offlineCollectionLogPage,builder: (context,state){
          return OfflineCollectionLogPage();
        }),
      GoRoute(path: AppRoutesConstants.recentCashCollectionsPage,builder: (context,state){
          return RecentCashCollectionsPage();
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
          return VisibilityDetector(key: const Key('media_player'), onVisibilityChanged: (info){
            final bloc = context.read<MediaPlayerBloc>();
            if(info.visibleFraction == 0)
            {
              bloc.add(PauseMedia());
            }else {
      bloc.add(PlayMedia());
    }
          }, child: MediaPage());
        },
      
      routes: [
          GoRoute(path: AppRoutesConstants.recordedVideoPage,builder: (context,state){
          return RecordedVideoPage();
        }),
          GoRoute(
            path: AppRoutesConstants.recordedAudioPage,
            builder: (context,state){return RecordedAudioPage();},
           
            
            ),

      ]
      ),
       
    ]),


      StatefulShellBranch(routes: [

      GoRoute(
        path: AppRoutesConstants.paymentPage,
        builder: (context, state) {
          return OfferingsAndPayPage();

        },
        routes: [
          GoRoute(path: AppRoutesConstants.familySubscriptionPage,
          builder: (context,state){
            return FamilySubscriptionPage();
          }
          ),
          GoRoute(path: AppRoutesConstants.chooseOfferingCategoryPage,
          builder: (context,state){
            return ChooseOfferingCategoryPage();
          }
          )
        ]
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
            path: AppRoutesConstants.updateProfilePage,
            builder: (context, state) => const UpdateProfilePage(),
          ),
          GoRoute(
            path: AppRoutesConstants.notificationPage,
            builder: (context, state) => NotificationPage(),
          ),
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
          return  LoginPage();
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
      GoRoute(
  path: AppRoutesConstants.fullScreen,
  builder: (context, state) {
    return BlocProvider.value(
      value: context.read<MediaPlayerBloc>(),
      child: const FullScreenPlayerPage(),
    );
  },
),
    ],
  );
}
