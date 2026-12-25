import 'package:church_user/core/language/l10n/generated/app_localizations.dart';
import 'package:church_user/core/theme/app_colors.dart';
import 'package:church_user/core/theme/app_fonts.dart';
import 'package:church_user/core/theme/app_sizes.dart';
import 'package:material_ui/material_ui.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:flutter/material.dart' as flutter;

class CalendarWidget extends StatefulWidget {
  VoidCallback onTap;
  CalendarWidget({super.key, required this.onTap});

  @override
  State<CalendarWidget> createState() => _CalendarWidgetState();
}

class _CalendarWidgetState extends State<CalendarWidget> {
  DateTime _focusedDay = DateTime(2026, 12, 1);
  DateTime? _selectedDay = DateTime(2026, 12, 5);

  // Highlighted dates from the design
  final Set<DateTime> _highlightedDates = {
    DateTime(2026, 12, 5),
    DateTime(2026, 12, 6),
    DateTime(2026, 12, 12),
    DateTime(2026, 12, 19),
    DateTime(2026, 12, 24),
  };

  bool _isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  bool _isHighlighted(DateTime day) {
    return _highlightedDates.any((d) => _isSameDay(d, day));
  }

  ///HERE USING FLUTTER PACKAGE EXPLICITLY  BECAUSE THE TABLE CALENDAR PACKAGE IS NOT MIGRATED TO  material_ui
  @override
  Widget build(BuildContext context) {
    return flutter.Material(
      color: AppColors.white,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(AppSizes.paddingSM),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(AppSizes.radiusLG),
          border: Border.all(color: AppColors.border),
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final daySize = constraints.maxWidth / DateTime.daysPerWeek;
            final captionHeight = MediaQuery.textScalerOf(context)
                .scale(AppSizes.fontSM);
            return TableCalendar(
              rowHeight:
                  daySize.clamp(
                    AppSizes.minTapTarget * 0.75,
                    AppSizes.buttonHeight,
                  ) +
                  captionHeight,
              daysOfWeekHeight: captionHeight + AppSizes.paddingSM,
              locale: Localizations.localeOf(context).toLanguageTag(),
              firstDay: DateTime(2026, 1, 1),
              lastDay: DateTime(2027, 12, 31),
              focusedDay: _focusedDay,
              calendarFormat: CalendarFormat.month,
              startingDayOfWeek: StartingDayOfWeek.sunday,
              availableCalendarFormats: {
                CalendarFormat.month: AppLocalizations.of(context)!.month,
              },
              headerStyle: HeaderStyle(
                formatButtonVisible: false,
                titleCentered: true,
                leftChevronIcon: Icon(
                  Icons.chevron_left_rounded,
                  color: AppColors.textSecondary,
                  size: AppSizes.iconSM,
                ),
                rightChevronIcon: Icon(
                  Icons.chevron_right_rounded,
                  color: AppColors.textSecondary,
                  size: AppSizes.iconSM,
                ),
                titleTextStyle: AppFonts.heading3,
                headerPadding: EdgeInsets.symmetric(
                  vertical: AppSizes.paddingSM,
                ),
              ),
              daysOfWeekStyle: DaysOfWeekStyle(
                dowTextFormatter: (date, locale) {
                  final l10n = AppLocalizations.of(context)!;
                  final days = [
                    l10n.shortSunday,
                    l10n.shortMonday,
                    l10n.shortTuesday,
                    l10n.shortWednesday,
                    l10n.shortThursday,
                    l10n.shortFriday,
                    l10n.shortSaturday,
                  ];
                  return days[date.weekday % 7];
                },
                weekdayStyle: AppFonts.caption.copyWith(
                  color: AppColors.textLight,
                ),
                weekendStyle: AppFonts.caption.copyWith(
                  color: AppColors.textLight,
                ),
              ),
              calendarStyle: CalendarStyle(
                outsideDaysVisible: false,
                defaultTextStyle: AppFonts.caption.copyWith(
                  color: AppColors.textPrimary,
                ),
                weekendTextStyle: AppFonts.caption.copyWith(
                  color: AppColors.textPrimary,
                ),
                selectedDecoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(AppSizes.radiusSM),
                ),
                selectedTextStyle: AppFonts.caption.copyWith(
                  color: AppColors.white,
                  fontWeight: FontWeight.w600,
                ),
                todayDecoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(AppSizes.radiusSM),
                ),
                todayTextStyle: AppFonts.caption.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                ),
                defaultDecoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppSizes.radiusSM),
                ),
                weekendDecoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppSizes.radiusSM),
                ),
                cellMargin: EdgeInsets.all(AppSizes.marginXS),
              ),
              calendarBuilders: CalendarBuilders(
                defaultBuilder: (context, day, focusedDay) {
                  if (_isHighlighted(day)) {
                    return Container(
                      margin: EdgeInsets.all(AppSizes.marginXS),
                      decoration: BoxDecoration(
                        color: AppColors.background,
                        borderRadius: BorderRadius.circular(AppSizes.radiusSM),
                      ),
                      child: Center(
                        child: Text(
                          '${day.day}',
                          style: AppFonts.caption.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    );
                  }
                  return null;
                },
              ),
              selectedDayPredicate: (day) {
                if (_selectedDay == null) return false;
                return _isSameDay(_selectedDay!, day);
              },
              onDaySelected: (selectedDay, focusedDay) {
                widget.onTap();
              },
              onPageChanged: (focusedDay) {
                // TODO: Handle month change
              },
            );
          },
        ),
      ),
    );
  }
}
