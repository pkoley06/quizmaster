import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_text.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/l10n_ext.dart';
import '../../core/widgets/app_widgets.dart';
import 'settings_provider.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final settings = ref.watch(settingsProvider);
    final notifier = ref.read(settingsProvider.notifier);
    final current = context.langCode;

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsetsDirectional.fromSTEB(
              AppSpacing.page, AppSpacing.md, AppSpacing.page, AppSpacing.xxl),
          children: [
            Row(children: [
              SquareIconButton(
                icon: Icons.chevron_left_rounded,
                tooltip: l.backHome,
                onPressed: () => context.canPop() ? context.pop() : context.go('/home'),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(child: Text(l.settings, style: context.screenTitle)),
            ]),
            const SizedBox(height: AppSpacing.xl),
            _Section(
              icon: Icons.palette_outlined,
              title: l.appearance,
              child: ChoicePills<ThemeMode>(
                value: settings.themeMode,
                onChanged: notifier.setThemeMode,
                options: [
                  (ThemeMode.system, l.themeSystem, null),
                  (ThemeMode.light, l.themeLight, null),
                  (ThemeMode.dark, l.themeDark, null),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            _Section(
              icon: Icons.translate_rounded,
              title: l.language,
              child: ChoicePills<String>(
                value: current,
                onChanged: notifier.setLanguage,
                options: const [
                  ('en', 'English', null),
                  ('hi', 'हिन्दी', null),
                  ('bn', 'বাংলা', null),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.icon, required this.title, required this.child});
  final IconData icon;
  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    return AppCard(
      radius: AppRadius.xl - 2,
      padding: const EdgeInsets.all(AppSpacing.lg + 2),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
                color: c.brandSoft,
                borderRadius: BorderRadius.circular(AppRadius.sm)),
            child: Icon(icon, size: 19, color: c.brand),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(child: Text(title, style: context.cardTitle)),
        ]),
        const SizedBox(height: AppSpacing.lg),
        child,
      ]),
    );
  }
}
