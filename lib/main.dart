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

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  setupDI(); // Регистрируем все зависимости (БД, Репозиторий, BLoC)
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Drift + DI Архитектура — Видеокарты',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.lightGreen),
        useMaterial3: true,
      ),
      initialRoute: Routes.loading,
      routes: {
        Routes.loading: (context) => const LoadingPage(),
        Routes.login: (context) => const LoginPage(),
        Routes.signup: (context) => const RegisterPage(),
        // Получаем BLoC из DI-контейнера GetIt
        Routes.home: (context) => BlocProvider(
          create: (_) => getIt<VideoCardsBloc>()..add(const LoadVideoCardsEvent()),
          child: const HomePage(),
        ),
        Routes.detail: (context) => const DetailPage(),
      },
    );
  }
}