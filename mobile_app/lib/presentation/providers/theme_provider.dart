import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/storage/local_storage.dart';

class ThemeNotifier extends StateNotifier<ThemeMode> {
  final LocalStorage _localStorage;

  ThemeNotifier(this._localStorage) : super(ThemeMode.light) {
    _loadTheme();
  }

  Future<void> _loadTheme() async {
    final mode = await _localStorage.getThemeMode();
    switch (mode) {
      case 'dark':
        state = ThemeMode.dark;
        break;
      case 'light':
        state = ThemeMode.light;
        break;
      default:
        state = ThemeMode.system;
    }
  }

  Future<void> _persistTheme() async {
    final mode = state == ThemeMode.dark
        ? 'dark'
        : state == ThemeMode.light
            ? 'light'
            : 'system';
    await _localStorage.setThemeMode(mode);
  }

  void toggleTheme() {
    state = state == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    _persistTheme();
  }

  void setTheme(ThemeMode mode) {
    state = mode;
    _persistTheme();
  }
}

final themeProvider = StateNotifierProvider<ThemeNotifier, ThemeMode>((ref) {
  final localStorage = ref.watch(localStorageProvider);
  return ThemeNotifier(localStorage);
});
