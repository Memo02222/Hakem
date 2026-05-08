import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_strings.dart';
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
    final theme = Theme.of(context);
    final biographyState = ref.watch(biographyProvider);
    final isLoading = biographyState is BiographyLoading;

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
      body: Container(
        decoration: const BoxDecoration(gradient: AppTheme.mainGradient),
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(theme),
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 12),
                      _buildWelcomeText(theme),
                      const SizedBox(height: 32),
                      _buildSearchSection(theme, isLoading),
                      const SizedBox(height: 24),
                      _buildResultArea(biographyState, theme),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(ThemeData theme) {
    final selectedModel = ref.watch(selectedModelProvider);
    
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          const HakeemLogo(size: 40),
          const SizedBox(width: 12),
          Text(
            AppStrings.appName,
            style: GoogleFonts.cairo(
              fontWeight: FontWeight.bold,
              fontSize: 20,
              color: theme.colorScheme.tertiary,
            ),
          ),
          const Spacer(),
          _buildModelSelector(theme, selectedModel),
          IconButton(
            onPressed: () => context.push('/history'),
            icon: Icon(Icons.history_rounded, color: theme.colorScheme.tertiary),
          ),
          IconButton(
            onPressed: () => context.push('/settings'),
            icon: Icon(Icons.settings_rounded, color: theme.colorScheme.tertiary),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 600.ms).slideY(begin: -0.2, end: 0);
  }

  Widget _buildModelSelector(ThemeData theme, String selectedModel) {
    return Container(
      margin: const EdgeInsets.only(left: 4),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.colorScheme.primary.withOpacity(0.2)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: selectedModel,
          dropdownColor: theme.colorScheme.surface,
          style: GoogleFonts.cairo(color: theme.colorScheme.primary, fontWeight: FontWeight.bold, fontSize: 11),
          icon: Icon(Icons.bolt_rounded, color: theme.colorScheme.primary, size: 16),
          items: const [
            DropdownMenuItem(value: 'gemini-1.5-flash', child: Text('Flash')),
            DropdownMenuItem(value: 'gemini-1.5-pro', child: Text('Pro')),
          ],
          onChanged: (val) {
            if (val != null) {
              ref.read(selectedModelProvider.notifier).setModel(val);
            }
          },
        ),
      ),
    );
  }

  Widget _buildWelcomeText(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.subtitleHeader,
          style: GoogleFonts.cairo(
            fontSize: 28,
            fontWeight: FontWeight.w900,
            color: Colors.white,
            height: 1.2,
          ),
        ).animate().fadeIn(delay: 200.ms).slideX(begin: -0.1, end: 0),
        const SizedBox(height: 8),
        Text(
          AppStrings.subtitleDesc,
          style: GoogleFonts.cairo(
            fontSize: 15,
            color: Colors.white70,
            height: 1.5,
          ),
        ).animate().fadeIn(delay: 400.ms).slideX(begin: -0.1, end: 0),
      ],
    );
  }

  Widget _buildSearchSection(ThemeData theme, bool isLoading) {
    return Column(
      children: [
        Animate(
          effects: [
            FadeEffect(delay: 600.ms),
            ScaleEffect(begin: const Offset(0.95, 0.95)),
          ],
          child: Container(
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: theme.colorScheme.primary.withOpacity(0.1),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: TextField(
              controller: _nameController,
              focusNode: _focusNode,
              enabled: !isLoading,
              textInputAction: TextInputAction.search,
              style: GoogleFonts.cairo(fontSize: 18, color: Colors.white),
              decoration: const InputDecoration(
                hintText: AppStrings.searchHint,
                prefixIcon: Icon(Icons.search_rounded, size: 24),
              ),
              onSubmitted: (_) => _fetchBiography(),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Animate(
          effects: [
            FadeEffect(delay: 800.ms),
            SlideEffect(begin: const Offset(0, 0.2), end: Offset.zero),
          ],
          child: SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: isLoading ? null : _fetchBiography,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 20),
              ),
              child: isLoading
                  ? const SizedBox(
                      height: 24,
                      width: 24,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.5,
                        color: AppTheme.midnightTeal,
                      ),
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.auto_stories_rounded, size: 22),
                        const SizedBox(width: 12),
                        Text(AppStrings.searchButton),
                      ],
                    ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildResultArea(BiographyState state, ThemeData theme) {
    if (state is BiographyIdle) {
      return const SizedBox();
    }

    return Animate(
      effects: [
        FadeEffect(duration: 600.ms),
        SlideEffect(begin: const Offset(0, 0.1), end: Offset.zero),
      ],
      child: Container(
        constraints: const BoxConstraints(minHeight: 300),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(32),
          border: Border.all(color: Colors.white.withOpacity(0.1)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 40,
              offset: const Offset(0, 20),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(32),
          child: switch (state) {
            BiographyLoading() => _buildLoading(theme),
            BiographyError(:final message) => _buildError(message, theme),
            BiographySuccess(:final text) => _buildContent(text, theme),
            _ => const SizedBox(),
          },
        ),
      ),
    );
  }

  Widget _buildLoading(ThemeData theme) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const HakeemLogo(size: 80)
            .animate(onPlay: (c) => c.repeat())
            .shimmer(duration: 1500.ms)
            .scale(begin: const Offset(0.8, 0.8), end: const Offset(1.1, 1.1), curve: Curves.easeInOutSine),
        const SizedBox(height: 32),
        Text(
          AppStrings.loadingText,
          textAlign: TextAlign.center,
          style: GoogleFonts.cairo(fontSize: 16, color: theme.colorScheme.primary, fontWeight: FontWeight.bold),
        ).animate(onPlay: (c) => c.repeat()).fadeIn(duration: 1000.ms).then().fadeOut(duration: 1000.ms),
      ],
    );
  }

  Widget _buildError(String message, ThemeData theme) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(Icons.auto_fix_off_rounded, color: Colors.orangeAccent, size: 64),
        const SizedBox(height: 20),
        Text(
          message,
          textAlign: TextAlign.center,
          style: GoogleFonts.cairo(color: Colors.orangeAccent, fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  Widget _buildContent(String text, ThemeData theme) {
    return MarkdownBody(
      data: text,
      selectable: true,
      styleSheet: MarkdownStyleSheet(
        h1: GoogleFonts.cairo(color: theme.colorScheme.tertiary, fontWeight: FontWeight.bold, fontSize: 28, height: 1.5),
        h2: GoogleFonts.cairo(color: theme.colorScheme.primary, fontWeight: FontWeight.bold, fontSize: 22, height: 1.5),
        p: GoogleFonts.cairo(fontSize: 17, height: 1.8, color: Colors.white.withOpacity(0.85)),
        listBullet: TextStyle(color: theme.colorScheme.primary, fontSize: 20),
        blockquoteDecoration: BoxDecoration(
          color: theme.colorScheme.primary.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border(right: BorderSide(color: theme.colorScheme.primary, width: 4)),
        ),
        blockquote: GoogleFonts.cairo(fontSize: 18, color: Colors.white, fontStyle: FontStyle.italic, height: 1.7),
      ),
    );
  }
}
