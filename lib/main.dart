
import 'package:church_user/core/app_routers/app_router.dart';
import 'package:church_user/core/language/l10n/generated/app_localizations.dart';
import 'package:church_user/core/theme/app_colors.dart';
import 'package:church_user/core/theme/app_fonts.dart';
import 'package:church_user/features/media_page/presentation/bloc/media_player_bloc.dart';
import 'package:church_user/shared/audio_player/bloc/audio_player_bloc.dart';
import 'package:church_user/shared/language_bloc/bloc/language_bloc.dart';
import 'package:church_user/shared/language_bloc/bloc/language_event.dart';
import 'package:church_user/shared/language_bloc/bloc/language_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:just_audio/just_audio.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() {
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (ctx) =>
              LanguageBloc()..add(CheckSavedLanguageEvent()),
        ),
        BlocProvider(create: (ctx)=>MediaPlayerBloc()),
        BlocProvider(create: (ctx)=>AudioPlayerBloc(AudioPlayer())),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return BlocBuilder<LanguageBloc, LanguageState>(
          builder: (context, state) {
            return MaterialApp.router(
              debugShowCheckedModeBanner: false,
              onGenerateTitle: (context) => AppLocalizations.of(context)!.appName,

              // Localization
              locale: state.locale,
              localizationsDelegates: [
                AppLocalizations.delegate,
                ...GlobalMaterialLocalizations.delegates,
              ],
              supportedLocales: AppLocalizations.supportedLocales,

              // Theme
              theme: ThemeData(
                useMaterial3: true,
                scaffoldBackgroundColor: AppColors.white,

                colorScheme: ColorScheme.fromSeed(
                  seedColor: AppColors.primary,
                  primary: AppColors.primary,
                  secondary: AppColors.secondary,
                  surface: AppColors.surface,
                  error: AppColors.error,
                ),

                fontFamily: AppFonts.body.fontFamily,

                appBarTheme: AppBarTheme(
                  backgroundColor: AppColors.white,
                  surfaceTintColor: Colors.transparent,
                  foregroundColor: AppColors.primary,
                  elevation: 0,
                  centerTitle: false,
                  titleTextStyle: AppFonts.title.copyWith(
                    color: AppColors.primary,
                  ),
                ),

                cardTheme: CardThemeData(
                  color: AppColors.surface,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16.r),
                    side: const BorderSide(
                      color: AppColors.border,
                    ),
                  ),
                ),

                inputDecorationTheme: InputDecorationTheme(
                  filled: true,
                  fillColor: AppColors.surface,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.r),
                    borderSide: const BorderSide(
                      color: AppColors.border,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.r),
                    borderSide: const BorderSide(
                      color: AppColors.border,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.r),
                    borderSide: const BorderSide(
                      color: AppColors.primary,
                      width: 1.5,
                    ),
                  ),
                ),

                elevatedButtonTheme: ElevatedButtonThemeData(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: AppColors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    textStyle: AppFonts.button,
                  ),
                ),

                textButtonTheme: TextButtonThemeData(
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.primary,
                    textStyle: AppFonts.body.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

                dividerTheme: const DividerThemeData(
                  color: AppColors.divider,
                  space: 1,
                  thickness: 1,
                ),
              ),

              // Navigation
              routerConfig: AppRouter.goRoute,
            );
          },
        );
      },
    );
  }
}
