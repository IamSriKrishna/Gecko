import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gecko/core/bloc/theme_state.dart';
import 'package:gecko/core/cache/cache_key.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeBloc extends Cubit<ThemeState> {
  final SharedPreferences sharedPreferences;

  ThemeBloc(this.sharedPreferences) : super(const ThemeState());

  Future<void> loadTheme() async {
    final savedTheme = sharedPreferences.getString(CacheKey.themeKey);

    final themeMode = ThemeMode.values.firstWhere(
      (mode) => mode.name == savedTheme,
      orElse: () => ThemeMode.system,
    );

    emit(state.copyWith(themeMode: themeMode));
  }

  Future<void> changeTheme(ThemeMode themeMode) async {
    await sharedPreferences.setString(CacheKey.themeKey, themeMode.name);

    emit(state.copyWith(themeMode: themeMode));
  }
}
