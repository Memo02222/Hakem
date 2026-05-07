import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'firebase_options.dart';
import 'core/theme/app_theme.dart';
import 'core/localization/app_localizations.dart';
import 'core/router/app_router.dart';
import 'data/repositories/firestore_history_repository.dart';
import 'data/repositories/settings_repository.dart';
import 'domain/providers/history_provider.dart';
import 'domain/providers/settings_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Firebase with dummy/actual options
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    // Perform Anonymous Login to secure history to this device
    await FirebaseAuth.instance.signInAnonymously();
  } catch (e) {
    debugPrint('Firebase initialization error (replace dummy keys): $e');
  }

  // Load env
  await dotenv.load(fileName: ".env");

  // Init Hive (still used for settings)
  await Hive.initFlutter();
  
  // Init Repositories
  final firestoreRepo = FirestoreHistoryRepository();
  await firestoreRepo.init();
  
  final settingsRepo = SettingsRepository();
  await settingsRepo.init();

  runApp(
    ProviderScope(
      overrides: [
        historyRepositoryProvider.overrideWithValue(firestoreRepo),
        settingsRepositoryProvider.overrideWithValue(settingsRepo),
      ],
      child: const HakeemElzamanApp(),
    ),
  );
}

class HakeemElzamanApp extends ConsumerWidget {
  const HakeemElzamanApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    final locale = ref.watch(localeProvider);

    return MaterialApp.router(
      title: AppLocalizations.of(context, locale).appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: themeMode,
      locale: locale,
      supportedLocales: const [Locale('ar'), Locale('en')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      routerConfig: AppRouter.router,
    );
  }
}

