import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:otlob/core/utils/cache/cache_helper.dart';

part 'theme_state.dart';

const _kDarkModeKey = 'isDarkMode';

class ThemeCubit extends Cubit<ThemeState> {
  ThemeCubit()
      : super(
          (CacheHelper.getBool(key: _kDarkModeKey) ?? false)
              ? ThemeDark()
              : ThemeLight(),
        );

  bool get isDark => state is ThemeDark;

  ThemeMode get themeMode => isDark ? ThemeMode.dark : ThemeMode.light;

  Future<void> toggleTheme() async {
    final newIsDark = !isDark;
    await CacheHelper.set(key: _kDarkModeKey, value: newIsDark);
    emit(newIsDark ? ThemeDark() : ThemeLight());
  }
}
