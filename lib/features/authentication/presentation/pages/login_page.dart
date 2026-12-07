import 'package:church_user/core/app_routers/app_routes_constants.dart';
import 'package:church_user/core/language/l10n/generated/app_localizations.dart';
import 'package:church_user/core/theme/app_colors.dart';
import 'package:church_user/core/theme/app_fonts.dart';
import 'package:church_user/core/theme/app_sizes.dart';
import 'package:church_user/shared/app_bar/app_bar.dart';

import 'package:church_user/shared/app_textfields/app_password_fields.dart';
import 'package:church_user/shared/app_textfields/app_textfields.dart';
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppAppBar(
        title: "",
        showBackButton: false,
        actions: [
          IconButton(
            onPressed: () {
              //currently  only  change to  malayalam
              context.read<LanguageBloc>().add(
                ChangeLanguageEvent(languageCode: 'ml'),
              );
            },
            icon: Icon(Icons.language_outlined),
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
                      constraints: const BoxConstraints(maxWidth: 440),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          // Church icon
                          Icon(
                            Icons.add,
                            size: AppSizes.iconLG,
                            color: AppColors.primary,
                          ),

                          SizedBox(height: AppSizes.paddingSM),

                          // Welcome heading
                          Text(
                            AppLocalizations.of(context)!.welcomeBack,
                            textAlign: TextAlign.center,
                            style: AppFonts.heading1.copyWith(
                              color: AppColors.primaryDark,
                            ),
                          ),

                          SizedBox(height: AppSizes.paddingLG),

                          // Login tabs
                          Container(
                            height: AppSizes.buttonHeight * 0.9,
                            padding: EdgeInsets.all(AppSizes.paddingXS),
                            decoration: BoxDecoration(
                              color: AppColors.background,
                              borderRadius: BorderRadius.circular(
                                AppSizes.radiusMD,
                              ),
                            ),
                            child: TabBar(
                              controller: _tabController,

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
                              tabs:  [
                                Tab(text: AppLocalizations.of(context)!.mobile),
                                Tab(text: '${AppLocalizations.of(context)!.memberId} / ${AppLocalizations.of(context)!.email}'),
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
                                            label: AppLocalizations.of(context)!
                                                .mobileNumberHint,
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
                                                label:
                                                    '${AppLocalizations.of(context)!.memberId}/ ${AppLocalizations.of(context)!.email}',
                                                controller: memberController,
                                                hint:
                                                    state.locale == Locale('en')?"Enter your Member ID or Email":"${"${AppLocalizations.of(context)!.your} "}${AppLocalizations.of(context)!.memberId}/${"${AppLocalizations.of(context)!.email} "}${AppLocalizations.of(context)!.enter}",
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
                                                label:
                                                    AppLocalizations.of(context)!.password,
                                                controller: passwordController,
                                                hint:
                                                    state.locale == Locale('en')?"Enter your password":"${"${AppLocalizations.of(context)!.your} "}${AppLocalizations.of(context)!.password+" "}${AppLocalizations.of(context)!.enter}",
                                            
                                              );
                                            },
                                          ),

                                    
                                        ],
                                      ],
                                    ),
                                  ),

                                  SizedBox(height: AppSizes.paddingMD),

                                  // Dynamic login button
                                  SizedBox(
                                    height: AppSizes.buttonHeight * 0.9,
                                    child: ElevatedButton(
                                      onPressed: () {
                                        if (isMobile) {
                                          if (mobileController.text
                                              .trim()
                                              .isEmpty) {
                                            _showMessage(
                                              'Please enter your mobile number',
                                            );
                                            return;
                                          } else {
                                            //for otp  page
                                            // context.push(AppRoutesConstants.verifyNumberPage);
                                            context.push(
                                              AppRoutesConstants.homePage,
                                            );
                                          }

                                          // TODO: Call OTP API.
                                        } else {
                                          if (memberController.text
                                              .trim()
                                              .isEmpty) {
                                            _showMessage(
                                              'Please enter your Member ID or Email',
                                            );
                                            return;
                                          }

                                          if (passwordController.text.isEmpty) {
                                            _showMessage(
                                              'Please enter your password',
                                            );
                                            return;
                                          }

                                          // TODO: Call login API.
                                        }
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
                                        isMobile
                                            ? AppLocalizations.of(context)!
                                                  .sendOtp
                                            : AppLocalizations.of(context)!
                                                  .signIn,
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
                                  AppLocalizations.of(context)!
                                      .dontYouHaveAnAccount,
                                  style: AppFonts.caption,
                                ),
                                GestureDetector(
                                  onTap: () {
                                    context.push(
                                      AppRoutesConstants.registrationPage,
                                    );
                                  },
                                  child: Text(
                                    AppLocalizations.of(context)!
                                        .familyRegistration,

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

  // Show validation message
  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }
}
