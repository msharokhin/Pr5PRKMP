import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class ThemeCubit extends Cubit<ThemeMode> {
  // По умолчанию запускаем приложение в светлой теме
  ThemeCubit() : super(ThemeMode.light);

  /// Переключить тему между светлой и тёмной
  void toggleTheme() {
    emit(state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark);
  }
}
