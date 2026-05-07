import 'package:flutter/material.dart';

class AppStrings {
  final String appName;
  final String subtitle;
  final String searchHint;
  final String searchButton;
  final String loadingText;
  final String emptyState;
  final String emptyStateDesc;
  final String historyTitle;
  final String clearHistory;
  final String clearHistoryDesc;
  final String cancel;
  final String clear;
  final String noHistory;
  final String settingsTitle;
  final String theme;
  final String language;

  const AppStrings({
    required this.appName,
    required this.subtitle,
    required this.searchHint,
    required this.searchButton,
    required this.loadingText,
    required this.emptyState,
    required this.emptyStateDesc,
    required this.historyTitle,
    required this.clearHistory,
    required this.clearHistoryDesc,
    required this.cancel,
    required this.clear,
    required this.noHistory,
    required this.settingsTitle,
    required this.theme,
    required this.language,
  });
}

class AppLocalizations {
  static const arabic = AppStrings(
    appName: 'حكيم الزمان',
    subtitle: 'استحضر حكمة التاريخ\nاكتب اسم شخصية عربية تاريخية وسيكشف حكيم الزمان سيرتها',
    searchHint: 'ابن سينا، خالد بن الوليد، الخوارزمي...',
    searchButton: 'استحضر صفحات التاريخ',
    loadingText: 'حكيم الزمان يتصفح مخطوطات التاريخ...',
    emptyState: 'المخطوطة فارغة',
    emptyStateDesc: 'ابحث عن شخصية لتبدأ القراءة',
    historyTitle: 'سجل البحث',
    clearHistory: 'مسح السجل',
    clearHistoryDesc: 'هل تريد مسح جميع السجلات؟',
    cancel: 'إلغاء',
    clear: 'مسح',
    noHistory: 'لا يوجد سجل حتى الآن',
    settingsTitle: 'الإعدادات',
    theme: 'المظهر',
    language: 'اللغة',
  );

  static const english = AppStrings(
    appName: 'Hakeem Elzaman',
    subtitle: 'Summon the Wisdom of History\nEnter an Arab historical figure and Hakeem will reveal their biography',
    searchHint: 'Ibn Sina, Khalid ibn al-Walid...',
    searchButton: 'Summon History',
    loadingText: 'Hakeem is browsing the scrolls of history...',
    emptyState: 'The Scroll is Empty',
    emptyStateDesc: 'Search for a figure to begin reading',
    historyTitle: 'Search History',
    clearHistory: 'Clear History',
    clearHistoryDesc: 'Are you sure you want to clear all history?',
    cancel: 'Cancel',
    clear: 'Clear',
    noHistory: 'No history yet',
    settingsTitle: 'Settings',
    theme: 'Theme',
    language: 'Language',
  );

  static AppStrings of(BuildContext context, Locale locale) {
    return locale.languageCode == 'ar' ? arabic : english;
  }
}
