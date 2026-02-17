import 'package:flutter/material.dart';

import '../../app/app_routes.dart';
import '../../app/app_state.dart';
import '../../l10n/app_localizations.dart';
import '../../utils/asset_paths.dart';
import '../../widgets/app_text_field.dart';
import '../../widgets/category_chip.dart';
import '../../widgets/event_card.dart';

class HomeTab extends StatefulWidget {
  const HomeTab({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  late final TextEditingController _searchController;
  bool _controllerInit = false;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_controllerInit) return;
    final appState = AppStateScope.of(context);
    _searchController.text = appState.searchQuery;
    _controllerInit = true;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appState = AppStateScope.of(context);
    final l10n = AppLocalizations.of(context);

    return AnimatedBuilder(
      animation: appState,
      builder: (context, _) {
        final events = appState.filteredEvents;
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${l10n.t('welcomeBack')} ✨',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'John Safwat',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.calendar_today_outlined),
                        onPressed: () =>
                            Navigator.of(context).pushNamed(AppRoutes.calendar),
                      ),
                      IconButton(
                        icon: const Icon(Icons.settings_outlined),
                        onPressed: () =>
                            Navigator.of(context).pushNamed(AppRoutes.settings),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 16),
              AppTextField(
                controller: _searchController,
                hintText: l10n.t('searchEvents'),
                prefixIcon: Icons.search,
                onChanged: appState.setSearchQuery,
                textInputAction: TextInputAction.search,
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 44,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: AppState.categories.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 10),
                  itemBuilder: (context, index) {
                    final category = AppState.categories[index];
                    return CategoryChip(
                      text: l10n.t(category),
                      selected: appState.categoryFilter == category,
                      onTap: () => appState.setCategoryFilter(category),
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: events.isEmpty
                    ? Center(child: Text(l10n.t('noEvents')))
                    : ListView.separated(
                        itemCount: events.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          final event = events[index];
                          final isFavorite = appState.favorites.contains(
                            event.id,
                          );
                          return EventCard(
                            event: event,
                            isFavorite: isFavorite,
                            imagePath: AssetPaths.categoryImage(
                              event.categoryId,
                            ),
                            onFavorite: () => appState.toggleFavorite(event.id),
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
    );
  }
}
