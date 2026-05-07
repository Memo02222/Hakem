import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/localization/app_localizations.dart';
import '../../domain/providers/history_provider.dart';
import '../../domain/providers/settings_provider.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    final locale = ref.watch(localeProvider);
    final strings = AppLocalizations.of(context, locale);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          strings.settingsTitle,
          style: GoogleFonts.amiri(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: theme.colorScheme.primary,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Theme Toggle
          _SettingsTile(
            icon: themeMode == ThemeMode.dark ? Icons.dark_mode : Icons.light_mode,
            title: strings.theme,
            trailing: Switch(
              value: themeMode == ThemeMode.dark,
              onChanged: (_) => ref.read(themeModeProvider.notifier).toggleTheme(),
              activeThumbColor: theme.colorScheme.primary,
            ),
          ),
          const SizedBox(height: 12),
          // Language Toggle
          _SettingsTile(
            icon: Icons.language_rounded,
            title: strings.language,
            trailing: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: locale.languageCode,
                items: [
                  DropdownMenuItem(
                    value: 'ar',
                    child: Text('العربية', style: GoogleFonts.cairo()),
                  ),
                  DropdownMenuItem(
                    value: 'en',
                    child: Text('English', style: GoogleFonts.cairo()),
                  ),
                ],
                onChanged: (val) {
                  if (val != null) {
                    ref.read(localeProvider.notifier).setLocale(Locale(val));
                  }
                },
              ),
            ),
          ),
          const SizedBox(height: 12),
          // Clear History
          _SettingsTile(
            icon: Icons.delete_forever_rounded,
            title: strings.clearHistory,
            iconColor: Colors.redAccent,
            onTap: () async {
              final confirmed = await showDialog<bool>(
                context: context,
                builder: (_) => AlertDialog(
                  title: Text(strings.clearHistory, style: GoogleFonts.amiri(fontWeight: FontWeight.bold)),
                  content: Text(strings.clearHistoryDesc, style: GoogleFonts.cairo()),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context, false),
                      child: Text(strings.cancel, style: GoogleFonts.cairo()),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
                      onPressed: () => Navigator.pop(context, true),
                      child: Text(strings.clear, style: GoogleFonts.cairo(color: Colors.white)),
                    ),
                  ],
                ),
              );
              if (confirmed == true) {
                ref.read(historyProvider.notifier).clearAll();
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('تم المسح بنجاح')),
                  );
                }
              }
            },
          ),
        ],
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final Widget? trailing;
  final VoidCallback? onTap;
  final Color? iconColor;

  const _SettingsTile({
    required this.icon,
    required this.title,
    this.trailing,
    this.onTap,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListTile(
      onTap: onTap,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: theme.colorScheme.primary.withValues(alpha: 0.1)),
      ),
      tileColor: theme.colorScheme.surface,
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: (iconColor ?? theme.colorScheme.primary).withValues(alpha: 0.1),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: iconColor ?? theme.colorScheme.primary),
      ),
      title: Text(
        title,
        style: GoogleFonts.cairo(fontWeight: FontWeight.w600, fontSize: 16),
      ),
      trailing: trailing ?? (onTap != null ? Icon(Icons.chevron_right, color: theme.colorScheme.primary) : null),
    );
  }
}
