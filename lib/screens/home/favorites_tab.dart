import 'package:flutter/material.dart';

import '../../app/app_routes.dart';
import '../../app/app_state.dart';
import '../../l10n/app_localizations.dart';
import '../../utils/asset_paths.dart';
import '../../widgets/app_text_field.dart';
import '../../widgets/category_chip.dart';
import '../../widgets/event_card.dart';

class FavoritesTab extends StatefulWidget {
  const FavoritesTab({super.key});

  @override
  State<FavoritesTab> createState() => _FavoritesTabState();
}

class _FavoritesTabState extends State<FavoritesTab> {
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
        final events = appState.favoriteEvents;
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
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
