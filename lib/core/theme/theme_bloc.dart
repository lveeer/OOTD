import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../storage/hive_helper.dart';

part 'theme_event.dart';
part 'theme_state.dart';

/// 主题 BLoC - 管理应用主题模式
class ThemeBloc extends Bloc<ThemeEvent, ThemeState> {
  final HiveHelper _hiveHelper = HiveHelper.instance;
  static const String _themeModeKey = 'theme_mode';

  ThemeBloc() : super(const ThemeState()) {
    on<ThemeLoaded>(_onThemeLoaded);
    on<ThemeModeChanged>(_onThemeModeChanged);
  }

  Future<void> _onThemeLoaded(
    ThemeLoaded event,
    Emitter<ThemeState> emit,
  ) async {
    final themeModeString = _hiveHelper.getAppValue<String>(_themeModeKey);
    final themeMode = _parseThemeMode(themeModeString);
    emit(state.copyWith(themeMode: themeMode));
  }

  Future<void> _onThemeModeChanged(
    ThemeModeChanged event,
    Emitter<ThemeState> emit,
  ) async {
    await _hiveHelper.setAppValue(_themeModeKey, event.themeMode.name);
    emit(state.copyWith(themeMode: event.themeMode));
  }

  ThemeMode _parseThemeMode(String? value) {
    switch (value) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      case 'system':
      default:
        return ThemeMode.system;
    }
  }
}
