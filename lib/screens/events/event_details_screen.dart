import 'package:flutter/material.dart';

import '../../app/app_routes.dart';
import '../../app/app_state.dart';
import '../../l10n/app_localizations.dart';
import '../../models/event.dart';
import '../../utils/asset_paths.dart';

class EventDetailsScreen extends StatelessWidget {
  const EventDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appState = AppStateScope.of(context);
    final l10n = AppLocalizations.of(context);
    final eventId = ModalRoute.of(context)?.settings.arguments as String?;
    Event? event;
    for (final item in appState.events) {
      if (item.id == eventId) {
        event = item;
        break;
      }
    }

    if (event == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.t('eventDetails'))),
        body: Center(child: Text(l10n.t('noEvents'))),
      );
    }

    final eventData = event;

    final time = TimeOfDay.fromDateTime(eventData.dateTime);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.t('eventDetails')),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            onPressed: () => Navigator.of(
              context,
            ).pushNamed(AppRoutes.editEvent, arguments: eventData.id),
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
            onPressed: () {
              appState.deleteEvent(eventData.id);
              Navigator.of(context).pop();
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 180,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(20),
                ),
                alignment: Alignment.center,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.asset(
                    AssetPaths.categoryImage(eventData.categoryId),
                    width: double.infinity,
                    height: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                eventData.title,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.calendar_today,
                      color: theme.colorScheme.primary,
                    ),
                    const SizedBox(width: 10),
                    Text(l10n.formatDateLong(eventData.dateTime)),
                    const Spacer(),
                    Text(l10n.formatTime(time)),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Text(
                l10n.t('description'),
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              Text(eventData.description, style: theme.textTheme.bodyMedium),
              if (eventData.location.isNotEmpty) ...[
                const SizedBox(height: 12),
                Row(
                  children: [
                    Icon(
                      Icons.place_outlined,
                      color: theme.colorScheme.primary,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text('${l10n.t('location')}: ${eventData.location}'),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
