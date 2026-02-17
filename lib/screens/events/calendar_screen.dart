import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../app/app_routes.dart';
import '../../app/app_state.dart';
import '../../l10n/app_localizations.dart';
import '../../models/event.dart';
import '../../utils/asset_paths.dart';
import '../../widgets/event_card.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  List<Event> _eventsForDay(List<Event> events, DateTime day) {
    return events
        .where(
          (event) =>
              event.dateTime.year == day.year &&
              event.dateTime.month == day.month &&
              event.dateTime.day == day.day,
        )
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final appState = AppStateScope.of(context);
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.t('calendar'))),
      body: AnimatedBuilder(
        animation: appState,
        builder: (context, _) {
          final events = appState.events;
          final selectedDay = _selectedDay ?? _focusedDay;
          final dayEvents = _eventsForDay(events, selectedDay);

          return Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                TableCalendar<Event>(
                  locale: appState.languageCode,
                  firstDay: DateTime.utc(2020, 1, 1),
                  lastDay: DateTime.utc(2035, 12, 31),
                  focusedDay: _focusedDay,
                  selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
                  eventLoader: (day) => _eventsForDay(events, day),
                  onDaySelected: (selectedDay, focusedDay) {
                    setState(() {
                      _selectedDay = selectedDay;
                      _focusedDay = focusedDay;
                    });
                  },
                  calendarStyle: CalendarStyle(
                    todayDecoration: BoxDecoration(
                      color: Theme.of(
                        context,
                      ).colorScheme.primary.withOpacity(0.4),
                      shape: BoxShape.circle,
                    ),
                    selectedDecoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primary,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: dayEvents.isEmpty
                      ? Center(child: Text(l10n.t('noEvents')))
                      : ListView.separated(
                          itemCount: dayEvents.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: 12),
                          itemBuilder: (context, index) {
                            final event = dayEvents[index];
                            final isFavorite = appState.favorites.contains(
                              event.id,
                            );
                            return EventCard(
                              event: event,
                              isFavorite: isFavorite,
                              imagePath: AssetPaths.categoryImage(
                                event.categoryId,
                              ),
                              onFavorite: () =>
                                  appState.toggleFavorite(event.id),
                              onTap: () => Navigator.of(context).pushNamed(
                                AppRoutes.eventDetails,
                                arguments: event.id,
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
