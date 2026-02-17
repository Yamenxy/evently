import 'package:flutter/material.dart';

import '../../app/app_routes.dart';
import '../../app/app_state.dart';
import '../../l10n/app_localizations.dart';
import '../../utils/asset_paths.dart';
import '../../widgets/app_button.dart';
import '../../widgets/section_title.dart';

class OnboardingStartScreen extends StatelessWidget {
  const OnboardingStartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appState = AppStateScope.of(context);
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.t('appName'))),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 220,
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(20),
                ),
                alignment: Alignment.center,
                child: Image.asset(
                  AssetPaths.onboardingStart,
                  height: 180,
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                l10n.t('onboardingTitle'),
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                l10n.t('onboardingSubtitle'),
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: 20),
              SectionTitle(
                title: l10n.t('language'),
                trailing: Row(
                  children: [
                    _LangChip(
                      text: l10n.t('english'),
                      selected: appState.languageCode == 'en',
                      onTap: () => appState.setLanguage('en'),
                    ),
                    const SizedBox(width: 12),
                    _LangChip(
                      text: l10n.t('arabic'),
                      selected: appState.languageCode == 'ar',
                      onTap: () => appState.setLanguage('ar'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              SectionTitle(
                title: l10n.t('theme'),
                trailing: Row(
                  children: [
                    Icon(
                      Icons.wb_sunny_outlined,
                      color: appState.isDark
                          ? theme.colorScheme.onSurface.withOpacity(0.4)
                          : theme.colorScheme.primary,
                    ),
                    Switch(
                      value: appState.isDark,
                      onChanged: (_) => appState.toggleTheme(),
                    ),
                    Icon(
                      Icons.nights_stay_outlined,
                      color: appState.isDark
                          ? theme.colorScheme.primary
                          : theme.colorScheme.onSurface.withOpacity(0.4),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              AppButton(
                text: l10n.t('start'),
                onPressed: () =>
                    Navigator.of(context).pushNamed(AppRoutes.onboardingFlow),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LangChip extends StatelessWidget {
  final String text;
  final bool selected;
  final VoidCallback onTap;

  const _LangChip({
    required this.text,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? theme.colorScheme.primary : theme.cardColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: theme.colorScheme.primary.withOpacity(selected ? 0.9 : 0.2),
          ),
        ),
        child: Text(
          text,
          style: theme.textTheme.labelLarge?.copyWith(
            color: selected ? Colors.white : theme.colorScheme.primary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
