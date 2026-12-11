import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'di/di.dart';
import 'routes.dart';
import 'pages/bloc/video_cards_bloc.dart';
import 'pages/loading_page.dart';
import 'pages/login_page.dart';
import 'pages/register_page.dart';
import 'pages/home_page.dart';
import 'pages/detail_page.dart';
import 'theme/theme_cubit.dart';
import 'theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  setupDI();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      // Получаем ThemeCubit из DI-контейнера
      create: (_) => getIt<ThemeCubit>(),
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, themeMode) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Видеокарты (Drift + Theme)',
            theme: AppTheme.light,       // Кастомная светлая тема
            darkTheme: AppTheme.dark,    // Кастомная тёмная тема
            themeMode: themeMode,        // Текущее состояние из Cubit
            initialRoute: Routes.loading,
            routes: {
              Routes.loading: (context) => const LoadingPage(),
              Routes.login: (context) => const LoginPage(),
              Routes.signup: (context) => const RegisterPage(),
              Routes.home: (context) => BlocProvider(
                create: (_) => getIt<VideoCardsBloc>()..add(const LoadVideoCardsEvent()),
                child: const HomePage(),
              ),
              Routes.detail: (context) => const DetailPage(),
            },
          );
        },
      ),
    );
  }
}
