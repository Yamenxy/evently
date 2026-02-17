import 'package:flutter/material.dart';

import '../../app/app_routes.dart';
import '../../l10n/app_localizations.dart';
import '../../utils/asset_paths.dart';
import '../../widgets/app_button.dart';
import 'onboarding_page.dart';

class OnboardingFlowScreen extends StatefulWidget {
  const OnboardingFlowScreen({super.key});

  @override
  State<OnboardingFlowScreen> createState() => _OnboardingFlowScreenState();
}

class _OnboardingFlowScreenState extends State<OnboardingFlowScreen> {
  final PageController _controller = PageController();
  int _currentIndex = 0;

  List<OnboardingPageData> _pages(AppLocalizations l10n) => [
    OnboardingPageData(
      title: l10n.t('findEventsTitle'),
      description: l10n.t('findEventsBody'),
    ),
    OnboardingPageData(
      title: l10n.t('planTitle'),
      description: l10n.t('planBody'),
    ),
    OnboardingPageData(
      title: l10n.t('connectTitle'),
      description: l10n.t('connectBody'),
    ),
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _goNext() {
    final total = _pages(AppLocalizations.of(context)).length;
    if (_currentIndex < total - 1) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.of(context).pushReplacementNamed(AppRoutes.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final pages = _pages(l10n);
    final isLast = _currentIndex == pages.length - 1;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.t('appName').toUpperCase()),
        actions: [
          TextButton(
            onPressed: () =>
                Navigator.of(context).pushReplacementNamed(AppRoutes.login),
            child: Text(l10n.t('skip')),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Expanded(
                child: PageView.builder(
                  controller: _controller,
                  onPageChanged: (index) =>
                      setState(() => _currentIndex = index),
                  itemCount: pages.length,
                  itemBuilder: (context, index) {
                    final page = pages[index];
                    final imagePath = AssetPaths
                        .onboarding[index % AssetPaths.onboarding.length];
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          height: 260,
                          decoration: BoxDecoration(
                            color: theme.colorScheme.primary.withOpacity(0.08),
                            borderRadius: BorderRadius.circular(24),
                          ),
                          alignment: Alignment.center,
                          child: Image.asset(
                            imagePath,
                            height: 200,
                            fit: BoxFit.contain,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          page.title,
                          style: theme.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          page.description,
                          style: theme.textTheme.bodyMedium,
                        ),
                      ],
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  pages.length,
                  (index) => AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    height: 8,
                    width: index == _currentIndex ? 24 : 8,
                    decoration: BoxDecoration(
                      color: index == _currentIndex
                          ? theme.colorScheme.primary
                          : theme.colorScheme.primary.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              AppButton(
                text: isLast ? l10n.t('getStarted') : l10n.t('next'),
                onPressed: _goNext,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
