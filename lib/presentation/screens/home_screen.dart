import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/localization/app_localizations.dart';
import '../../core/theme/app_theme.dart';
import '../../domain/providers/biography_provider.dart';
import '../../domain/providers/history_provider.dart';
import '../../domain/providers/settings_provider.dart';
import '../../data/models/history_entry_model.dart';
import '../widgets/hakeem_logo.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final TextEditingController _nameController = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  @override
  void dispose() {
    _nameController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _fetchBiography() {
    final name = _nameController.text.trim();
    if (name.isEmpty) return;
    _focusNode.unfocus();

    final modelName = ref.read(selectedModelProvider);
    ref.read(biographyProvider.notifier).generateBiography(name, modelName);
  }

  @override
  Widget build(BuildContext context) {
    final locale = ref.watch(localeProvider);
    final strings = AppLocalizations.of(context, locale);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final biographyState = ref.watch(biographyProvider);
    final isLoading = biographyState is BiographyLoading;

    // Listen to success state to save history
    ref.listen<BiographyState>(biographyProvider, (prev, next) {
      if (next is BiographySuccess && prev is BiographyLoading) {
        final name = _nameController.text.trim();
        final model = ref.read(selectedModelProvider);
        ref.read(historyProvider.notifier).addEntry(
          HistoryEntryModel(
            figureName: name,
            biography: next.text,
            modelUsed: model,
            createdAt: DateTime.now(),
          ),
        );
      }
    });

    return Scaffold(
      extendBodyBehindAppBar: true,
      resizeToAvoidBottomInset: true,
      appBar: _buildAppBar(context, strings, theme),
      body: Container(
        decoration: BoxDecoration(
          gradient: isDark ? AppTheme.darkGradient : AppTheme.lightGradient,
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            physics: const ClampingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildHeader(strings, theme)
                    .animate()
                    .slideY(begin: -0.2, end: 0, curve: Curves.easeOutCubic, duration: 800.ms)
                    .fadeIn(duration: 800.ms),
                const SizedBox(height: 24),
                _buildSearchField(strings, theme, isLoading)
                    .animate(target: isLoading ? 0.95 : 1)
                    .scale(duration: 300.ms),
                const SizedBox(height: 16),
                _buildSearchButton(strings, theme, isLoading),
                const SizedBox(height: 24),
                _buildResultArea(biographyState, strings, theme)
                    .animate(target: (biographyState is BiographyIdle) ? 0 : 1)
                    .slideY(begin: 0.1, end: 0, curve: Curves.easeOutCubic, duration: 600.ms)
                    .fadeIn(duration: 600.ms),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context, AppStrings strings, ThemeData theme) {
    final selectedModel = ref.watch(selectedModelProvider);

    return AppBar(
      centerTitle: false,
      title: Text(
        '⟡ ${strings.appName}',
        style: GoogleFonts.amiri(
          fontWeight: FontWeight.bold,
          fontSize: 24,
          color: theme.colorScheme.tertiary,
        ),
      ),
      actions: [
        IconButton(
          onPressed: () => context.push('/history'),
          icon: Icon(Icons.history_rounded, color: theme.colorScheme.tertiary),
          tooltip: strings.historyTitle,
        ),
        IconButton(
          onPressed: () => context.push('/settings'),
          icon: Icon(Icons.settings_rounded, color: theme.colorScheme.tertiary),
          tooltip: strings.settingsTitle,
        ),
        Container(
          margin: const EdgeInsets.only(left: 8, right: 8, top: 8, bottom: 8),
          padding: const EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: theme.colorScheme.tertiary.withValues(alpha: 0.4)),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: selectedModel,
              dropdownColor: theme.colorScheme.surface,
              style: GoogleFonts.cairo(color: theme.colorScheme.tertiary, fontWeight: FontWeight.bold, fontSize: 12),
              icon: Icon(Icons.keyboard_arrow_down_rounded, color: theme.colorScheme.tertiary, size: 20),
              items: const [
                DropdownMenuItem(value: 'gemini-2.5-flash', child: Text('2.5 Flash')),
                DropdownMenuItem(value: 'gemini-2.5-pro', child: Text('2.5 Pro')),
                DropdownMenuItem(value: 'gemini-pro-latest', child: Text('Pro Latest')),
              ],
              onChanged: (val) {
                if (val != null) {
                  ref.read(selectedModelProvider.notifier).setModel(val);
                }
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHeader(AppStrings strings, ThemeData theme) {
    return Column(
      children: [
        HakeemLogo(
          size: 100,
          primaryColor: theme.colorScheme.primary,
          accentColor: theme.colorScheme.tertiary,
        ),
        const SizedBox(height: 16),
        Text(
          strings.subtitle.split('\n')[0],
          style: GoogleFonts.amiri(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: theme.colorScheme.tertiary,
            shadows: [Shadow(color: Colors.black.withValues(alpha: 0.3), blurRadius: 4)],
          ),
        ),
        const SizedBox(height: 8),
        Text(
          strings.subtitle.split('\n')[1],
          textAlign: TextAlign.center,
          style: GoogleFonts.cairo(
            fontSize: 14,
            color: Colors.white.withValues(alpha: 0.8),
            height: 1.5,
          ),
        ),
      ],
    );
  }

  Widget _buildSearchField(AppStrings strings, ThemeData theme, bool isLoading) {
    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            blurRadius: 15,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: TextField(
        controller: _nameController,
        focusNode: _focusNode,
        enabled: !isLoading,
        textInputAction: TextInputAction.search,
        style: GoogleFonts.amiri(fontSize: 20, color: theme.colorScheme.onSurface, fontWeight: FontWeight.bold),
        decoration: InputDecoration(
          hintText: strings.searchHint,
          prefixIcon: Icon(Icons.search_rounded, color: theme.colorScheme.onSurface, size: 28),
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        ),
        onSubmitted: (_) => _fetchBiography(),
      ),
    );
  }

  Widget _buildSearchButton(AppStrings strings, ThemeData theme, bool isLoading) {
    return ElevatedButton(
      onPressed: isLoading ? null : _fetchBiography,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.auto_stories_rounded, size: 26),
          const SizedBox(width: 10),
          Text(
            isLoading ? strings.loadingText : strings.searchButton,
            style: GoogleFonts.amiri(fontSize: 22, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    ).animate(target: isLoading ? 0 : 1).shimmer(duration: const Duration(seconds: 2), curve: Curves.easeInOut);
  }

  Widget _buildResultArea(BiographyState state, AppStrings strings, ThemeData theme) {
    if (state is BiographyIdle) {
      return _buildEmptyState(strings, theme);
    }

    return Container(
      constraints: const BoxConstraints(minHeight: 200),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: theme.colorScheme.secondary.withValues(alpha: 0.5), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 20,
            spreadRadius: 2,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: switch (state) {
        BiographyLoading() => _buildLoading(strings, theme),
        BiographyError(:final message) => _buildError(message, theme),
        BiographySuccess(:final text) => _buildContent(text, theme),
        _ => const SizedBox(),
      },
    );
  }

  Widget _buildLoading(AppStrings strings, ThemeData theme) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        HakeemLogo(
          size: 60,
          primaryColor: theme.colorScheme.primary,
          accentColor: theme.colorScheme.secondary,
        ).animate(onPlay: (ctrl) => ctrl.repeat()).rotate(duration: const Duration(seconds: 2)),
        const SizedBox(height: 20),
        Text(
          strings.loadingText,
          textAlign: TextAlign.center,
          style: GoogleFonts.cairo(fontSize: 16, color: theme.colorScheme.onSurface, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }

  Widget _buildError(String message, ThemeData theme) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.error_outline_rounded, color: Colors.redAccent, size: 48),
        const SizedBox(height: 12),
        Text(
          message,
          textAlign: TextAlign.center,
          style: GoogleFonts.cairo(color: Colors.redAccent, fontSize: 15, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }

  Widget _buildContent(String text, ThemeData theme) {
    return MarkdownBody(
      data: text,
      styleSheet: MarkdownStyleSheet(
        h1: GoogleFonts.amiri(color: theme.colorScheme.onSurface, fontWeight: FontWeight.bold, fontSize: 26),
        h2: GoogleFonts.amiri(color: theme.colorScheme.secondary, fontWeight: FontWeight.bold, fontSize: 22),
        h3: GoogleFonts.amiri(color: theme.colorScheme.secondary, fontWeight: FontWeight.bold, fontSize: 18),
        p: GoogleFonts.cairo(fontSize: 16, height: 1.9, color: theme.textTheme.bodyMedium?.color),
        listBullet: TextStyle(color: theme.colorScheme.secondary, fontSize: 18),
        blockquoteDecoration: BoxDecoration(
          color: theme.colorScheme.secondary.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8),
          border: Border(left: BorderSide(color: theme.colorScheme.secondary, width: 4)),
        ),
        blockquote: GoogleFonts.amiri(fontSize: 18, color: theme.colorScheme.onSurface, fontStyle: FontStyle.italic, height: 1.7),
      ),
    );
  }

  Widget _buildEmptyState(AppStrings strings, ThemeData theme) {
    return Center(
      child: Column(
        children: [
          Icon(Icons.menu_book_rounded, size: 80, color: Colors.white.withValues(alpha: 0.2)),
          const SizedBox(height: 14),
          Text(
            '${strings.emptyState}\n${strings.emptyStateDesc}',
            textAlign: TextAlign.center,
            style: GoogleFonts.amiri(fontSize: 20, color: Colors.white.withValues(alpha: 0.5)),
          ),
        ],
      ),
    );
  }
}

