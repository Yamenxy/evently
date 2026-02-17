import 'package:flutter/material.dart';

import '../../app/app_state.dart';
import '../../l10n/app_localizations.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = AppStateScope.of(context);
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.t('settings'))),
      body: AnimatedBuilder(
        animation: appState,
        builder: (context, _) {
          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Card(
                child: ListTile(
                  title: Text(l10n.t('darkMode')),
                  trailing: Switch(
                    value: appState.isDark,
                    onChanged: (_) => appState.toggleTheme(),
                  ),
                ),
              ),
              Card(
                child: ListTile(
                  title: Text(l10n.t('language')),
                  subtitle: Text(appState.languageCode.toUpperCase()),
                  trailing: const Icon(Icons.translate),
                  onTap: () {
                    final next = appState.languageCode == 'en' ? 'ar' : 'en';
                    appState.setLanguage(next);
                  },
                ),
              ),
              Card(
                child: ListTile(
                  title: Text(l10n.t('filters')),
                  subtitle: Text(
                    '${l10n.t('all')} / ${l10n.t(appState.categoryFilter)}',
                  ),
                  trailing: const Icon(Icons.filter_alt_outlined),
                  onTap: () => appState.setCategoryFilter('all'),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
