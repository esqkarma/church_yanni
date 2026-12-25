import 'package:church_user/features/authentication/presentation/pages/widgets/auth_illustration.dart';
import 'package:church_user/core/app_routers/app_routes_constants.dart';
import 'package:church_user/core/language/l10n/generated/app_localizations.dart';
import 'package:church_user/core/theme/app_colors.dart';
import 'package:church_user/core/theme/app_fonts.dart';
import 'package:church_user/core/theme/app_sizes.dart';
import 'package:church_user/shared/widgets/app_bar/app_bar.dart';
import 'package:church_user/shared/widgets/app_bottom_sheet/app_bottom_sheet.dart';

import 'package:church_user/shared/widgets/app_textfields/app_password_fields.dart';
import 'package:church_user/shared/widgets/app_textfields/app_textfields.dart';
import 'package:church_user/shared/language_bloc/bloc/language_bloc.dart';
import 'package:church_user/shared/language_bloc/bloc/language_event.dart';
import 'package:church_user/shared/language_bloc/bloc/language_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  final TextEditingController mobileController = TextEditingController();

  final TextEditingController memberController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();

  final ValueNotifier<bool> _isMobileLogin = ValueNotifier(true);

  @override
  void initState() {
    super.initState();

    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();

    mobileController.dispose();
    memberController.dispose();
    passwordController.dispose();

    _isMobileLogin.dispose();

    super.dispose();
  }

  void changeLanguage(String languageCode) {
    context.read<LanguageBloc>().add(
      ChangeLanguageEvent(languageCode: languageCode),
    );
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tabHeight =
        MediaQuery.textScalerOf(context).scale(AppSizes.fontSM) * 2.5 +
        AppSizes.paddingSM;
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppAppBar(
        title: "",
        showBackButton: false,
        actions: [
          IconButton(
            onPressed: () {
              //showing language bottom sheet
              AppBottomSheet.show(
                context: context,
                title: l10n!.chooseLanguage,
                child: Column(
                  children: [
                    ListTile(
                      title: Text(l10n.english),
                      onTap: () {
                        changeLanguage('en');
                      },
                    ),
                    ListTile(
                      title: Text(l10n.malayalam),
                      onTap: () {
                        changeLanguage('ml');
                      },
                    ),
                  ],
                ),
              );
            },
            icon: Icon(Icons.translate_outlined),
          ),
        ],
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: AppSizes.paddingLG,
                      vertical: AppSizes.paddingLG,
                    ),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(
                        maxWidth: AppSizes.formMaxWidth,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const AuthIllustration(AuthIllustration.login),

                          SizedBox(height: AppSizes.paddingSM),

                          // Welcome heading
                          Text(
                            l10n!.welcomeBack,
                            textAlign: TextAlign.center,
                            style: AppFonts.heading1.copyWith(
                              color: AppColors.primaryDark,
                            ),
                          ),

                          SizedBox(height: AppSizes.paddingLG),

                          // Login tabs
                          Container(
                            padding: EdgeInsets.all(AppSizes.paddingXS),
                            decoration: BoxDecoration(
                              color: AppColors.background,
                              borderRadius: BorderRadius.circular(
                                AppSizes.radiusMD,
                              ),
                            ),
                            child: TabBar(
                              controller: _tabController,
                              labelPadding: EdgeInsets.symmetric(
                                horizontal: AppSizes.paddingXS,
                              ),

                              onTap: (index) {
                                _isMobileLogin.value = index == 0;
                              },

                              indicatorSize: TabBarIndicatorSize.tab,
                              dividerColor: Colors.transparent,
                              indicator: BoxDecoration(
                                color: AppColors.white,
                                borderRadius: BorderRadius.circular(
                                  AppSizes.radiusSM,
                                ),
                              ),
                              labelColor: AppColors.primary,
                              unselectedLabelColor: AppColors.textSecondary,
                              labelStyle: AppFonts.caption.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                              unselectedLabelStyle: AppFonts.caption,
                              tabs: [
                                Tab(
                                  height: tabHeight,
                                  child: Text(
                                    l10n.mobile,
                                    textAlign: TextAlign.center,
                                    maxLines: 2,
                                  ),
                                ),
                                Tab(
                                  height: tabHeight,
                                  child: Text(
                                    l10n.memberIdOrEmail,
                                    textAlign: TextAlign.center,
                                    maxLines: 2,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          SizedBox(height: AppSizes.paddingMD),

                          // Login form
                          ValueListenableBuilder<bool>(
                            valueListenable: _isMobileLogin,
                            builder: (context, isMobile, child) {
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  // Conditional input fields
                                  AnimatedSize(
                                    duration: const Duration(milliseconds: 250),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.stretch,
                                      children: [
                                        if (isMobile) ...[
                                          AppTextField(
                                            label: l10n!.mobileNumberHint,
                                            controller: mobileController,
                                            hint: '+91 98765 43210',
                                            keyboardType: TextInputType.phone,
                                          ),
                                        ] else ...[
                                          BlocBuilder<
                                            LanguageBloc,
                                            LanguageState
                                          >(
                                            builder: (context, state) {
                                              return AppTextField(
                                                label: AppLocalizations.of(
                                                  context,
                                                )!.memberIdOrEmail,
                                                controller: memberController,
                                                hint: AppLocalizations.of(
                                                  context,
                                                )!.enterYourMemberIdOrEmail,
                                                keyboardType:
                                                    TextInputType.emailAddress,
                                              );
                                            },
                                          ),

                                          SizedBox(height: AppSizes.paddingMD),
                                          BlocBuilder<
                                            LanguageBloc,
                                            LanguageState
                                          >(
                                            builder: (context, state) {
                                              return AppPasswordField(
                                                label: l10n!.password,
                                                controller: passwordController,
                                                hint: AppLocalizations.of(
                                                  context,
                                                )!.enterYourPassword,
                                              );
                                            },
                                          ),
                                        ],
                                      ],
                                    ),
                                  ),

                                  SizedBox(height: AppSizes.paddingMD),

                                  // Dynamic login button
                                  ConstrainedBox(
                                    constraints: BoxConstraints(
                                      minHeight: AppSizes.buttonHeight * 0.9,
                                    ),
                                    child: ElevatedButton(
                                      onPressed: () {
                                        context.push(
                                          AppRoutesConstants.homePage,
                                        );
                                        // if (isMobile) {
                                        //   if (mobileController.text
                                        //       .trim()
                                        //       .isEmpty) {
                                        //     AppSnackBar.error(context,
                                        //       'Please enter your mobile number',
                                        //     );
                                        //     return;
                                        //   } else {
                                        //     //for otp  page
                                        //     // context.push(AppRoutesConstants.verifyNumberPage);
                                        //     context.push(
                                        //       AppRoutesConstants.homePage,
                                        //     );
                                        //   }

                                        //   // TODO: Call OTP API.
                                        // } else {
                                        //   if (memberController.text
                                        //       .trim()
                                        //       .isEmpty) {
                                        //     AppSnackBar.error(context,
                                        //       'Please enter your Member ID or Email',
                                        //     );
                                        //     return;
                                        //   }

                                        //   if (passwordController.text.isEmpty) {
                                        //     AppSnackBar.error(context,
                                        //       'Please enter your password',
                                        //     );
                                        //     return;
                                        //   }

                                        //   // TODO: Call login API.
                                        // }
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: AppColors.primary,
                                        foregroundColor: AppColors.white,
                                        elevation: 0,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            AppSizes.radiusMD,
                                          ),
                                        ),
                                      ),
                                      child: Text(
                                        isMobile ? l10n!.sendOtp : l10n!.signIn,
                                        style: AppFonts.button,
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),

                          SizedBox(height: AppSizes.paddingMD),

                          // Registration link
                          Center(
                            child: Wrap(
                              alignment: WrapAlignment.center,
                              children: [
                                Text(
                                  l10n!.dontYouHaveAnAccount,
                                  style: AppFonts.caption,
                                ),
                                GestureDetector(
                                  onTap: () {
                                    context.push(
                                      AppRoutesConstants.registrationPage,
                                    );
                                  },
                                  child: Text(
                                    l10n!.familyRegistration,

                                    style: AppFonts.caption.copyWith(
                                      color: AppColors.primary,
                                      decoration: TextDecoration.none,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

}
