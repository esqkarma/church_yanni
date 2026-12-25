
import 'package:church_user/core/language/l10n/generated/app_localizations.dart';
import 'package:church_user/core/theme/app_colors.dart';
import 'package:church_user/core/theme/app_fonts.dart';
import 'package:church_user/core/theme/app_sizes.dart';
import 'package:church_user/features/notification_page/presentation/widgets/notification_card_widget.dart';
import 'package:material_ui/material_ui.dart';

enum NotificationType {
  notice,
  payment,
}

class NotificationItem {
  final String title;
  final String description;
  final String time;
  final NotificationType type;

  const NotificationItem({
    required this.title,
    required this.description,
    required this.time,
    required this.type,
  });
}

class NotificationPage extends StatefulWidget {
  const NotificationPage({super.key});

  @override
  State<NotificationPage> createState() => _NotificationPageState();
}

class _NotificationPageState extends State<NotificationPage> {
  final ValueNotifier<int> selectedTab = ValueNotifier<int>(0);

  List<NotificationItem> get notifications => [
    NotificationItem(
      title: AppLocalizations.of(context)!.generalNotices,
      description: AppLocalizations.of(context)!.parishMeetingAnnouncement,
      time: MaterialLocalizations.of(context).formatTimeOfDay(const TimeOfDay(hour: 10, minute: 30)),
      type: NotificationType.notice,
    ),
    NotificationItem(
      title: AppLocalizations.of(context)!.emergencyAndObituary,
      description: AppLocalizations.of(context)!.obituaryNoticeFromParish,
      time: AppLocalizations.of(context)!.yesterday,
      type: NotificationType.notice,
    ),
    NotificationItem(
      title: AppLocalizations.of(context)!.paymentReceipts,
      description: AppLocalizations.of(context)!.yourContributionReceiptIsReady,
      time: AppLocalizations.of(context)!.yesterday,
      type: NotificationType.payment,
    ),
    NotificationItem(
      title: AppLocalizations.of(context)!.liveStreamAlerts,
      description: AppLocalizations.of(context)!.holyQurbanaIsLiveNow,
      time: AppLocalizations.of(context)!.sun,
      type: NotificationType.notice,
    ),
    NotificationItem(
      title: AppLocalizations.of(context)!.personalWishes,
      description: AppLocalizations.of(context)!.birthdayGreetingsFromYourParish,
      time: AppLocalizations.of(context)!.sat,
      type: NotificationType.notice,
    ),
  ];

  @override
  void dispose() {
    selectedTab.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final tabs = [
      l10n.all,
      l10n.notices,
      l10n.payments,
    ];

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: EdgeInsets.fromLTRB(
                AppSizes.paddingMD,
                AppSizes.paddingMD,
                AppSizes.paddingMD,
                0,
              ),
              sliver: SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.notificationInbox,
                      style: AppFonts.title.copyWith(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: AppSizes.paddingMD),
                    _buildTabs(tabs),
                    SizedBox(height: AppSizes.paddingMD),
                  ],
                ),
              ),
            ),

            ValueListenableBuilder<int>(
              valueListenable: selectedTab,
              builder: (context, selected, _) {
                final filteredNotifications =
                    notifications.where((notification) {
                  if (selected == 1) {
                    return notification.type ==
                        NotificationType.notice;
                  }

                  if (selected == 2) {
                    return notification.type ==
                        NotificationType.payment;
                  }

                  return true;
                }).toList();

                return SliverPadding(
                  padding: EdgeInsets.fromLTRB(
                    AppSizes.paddingMD,
                    0,
                    AppSizes.paddingMD,
                    AppSizes.paddingMD,
                  ),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        if (index.isOdd) {
                          return SizedBox(
                            height: AppSizes.paddingSM,
                          );
                        }

                        final itemIndex = index ~/ 2;

                        return NotificationCardWidget(
                          notification:
                              filteredNotifications[itemIndex],
                        );
                      },
                      childCount: filteredNotifications.isEmpty
                          ? 0
                          : filteredNotifications.length * 2 - 1,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabs(List<String> tabs) {
    return Container(
      padding: EdgeInsets.all(AppSizes.paddingXS),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(
          AppSizes.radiusMD,
        ),
      ),
      child: ValueListenableBuilder<int>(
        valueListenable: selectedTab,
        builder: (context, selected, _) {
          return Row(
            children: List.generate(tabs.length, (index) {
              final isSelected = selected == index;

              return Expanded(
                child: GestureDetector(
                  onTap: () => selectedTab.value = index,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    padding: EdgeInsets.symmetric(
                      vertical: AppSizes.paddingSM,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppColors.white
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(
                        AppSizes.radiusMD,
                      ),
                      boxShadow: isSelected
                          ? [
                              BoxShadow(
                                color: AppColors.primary.withValues(
                                  alpha: 0.06,
                                ),
                                blurRadius: 5,
                                offset: const Offset(0, 2),
                              ),
                            ]
                          : null,
                    ),
                    child: Center(
                      child: Text(
                        tabs[index],
                        style: AppFonts.caption.copyWith(
                          color: isSelected
                              ? AppColors.primary
                              : AppColors.textSecondary,
                          fontWeight: isSelected
                              ? FontWeight.w700
                              : FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }),
          );
        },
      ),
    );
  }
}
