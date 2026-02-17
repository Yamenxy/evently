import 'package:flutter/material.dart';

import '../../app/app_routes.dart';
import '../../app/app_state.dart';
import '../../l10n/app_localizations.dart';
import '../../services/auth_service.dart';

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appState = AppStateScope.of(context);
    final l10n = AppLocalizations.of(context);

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const SizedBox(height: 12),
          CircleAvatar(
            radius: 42,
            backgroundColor: theme.colorScheme.primary,
            child: const Text(
              'ROUTE',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text('John Safwat', style: theme.textTheme.titleMedium),
          const SizedBox(height: 6),
          Text('johnsafwat.route@gmail.com', style: theme.textTheme.bodySmall),
          const SizedBox(height: 20),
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
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(appState.languageCode.toUpperCase()),
                  const SizedBox(width: 8),
                  const Icon(Icons.arrow_forward_ios, size: 16),
                ],
              ),
              onTap: () {
                final next = appState.languageCode == 'en' ? 'ar' : 'en';
                appState.setLanguage(next);
              },
            ),
          ),
          Card(
            child: ListTile(
              title: Text(l10n.t('settings')),
              trailing: const Icon(Icons.settings_outlined),
              onTap: () => Navigator.of(context).pushNamed(AppRoutes.settings),
            ),
          ),
          Card(
            child: ListTile(
              title: Text(l10n.t('logout')),
              trailing: const Icon(Icons.logout, color: Colors.redAccent),
              onTap: () async {
                await AuthService.signOut();
                if (!context.mounted) return;
                Navigator.of(context).pushReplacementNamed(AppRoutes.login);
              },
            ),
          ),
        ],
      ),
    );
  }
}
