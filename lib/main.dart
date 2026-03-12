import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/theme/design_tokens.dart';
import 'core/di/providers.dart';
import 'presentation/screens/main_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ローカルデータベースを初期化
  final container = ProviderContainer();
  final repository = container.read(pageRepositoryProvider);
  await repository.initialize();

  runApp(
    UncontrolledProviderScope(
      container: container,
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '自分ノート',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: DesignTokens.background,
        colorScheme: ColorScheme.light(
          primary: DesignTokens.accent,
          surface: DesignTokens.surface,
        ),
        fontFamily: DesignTokens.fontFamily,
      ),
      home: const MainScreen(),
    );
  }
}
