import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final appSettingsProvider =
    NotifierProvider<AppSettingsController, AppSettings>(
      AppSettingsController.new,
    );

class AppSettings {
  const AppSettings({
    this.locale = const Locale('en'),
    this.themeMode = ThemeMode.system,
    this.textScale = 1,
  });

  final Locale locale;
  final ThemeMode themeMode;
  final double textScale;

  AppSettings copyWith({
    Locale? locale,
    ThemeMode? themeMode,
    double? textScale,
  }) {
    return AppSettings(
      locale: locale ?? this.locale,
      themeMode: themeMode ?? this.themeMode,
      textScale: textScale ?? this.textScale,
    );
  }
}

class AppSettingsController extends Notifier<AppSettings> {
  @override
  AppSettings build() => const AppSettings();

  void setLocale(Locale locale) => state = state.copyWith(locale: locale);

  void setThemeMode(ThemeMode themeMode) =>
      state = state.copyWith(themeMode: themeMode);

  void setTextScale(double textScale) =>
      state = state.copyWith(textScale: textScale);
}
