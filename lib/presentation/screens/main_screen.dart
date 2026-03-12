import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../components/app_scaffold.dart';
import '../state/page_notifier.dart';

/// メイン画面
class MainScreen extends ConsumerStatefulWidget {
  const MainScreen({super.key});

  @override
  ConsumerState<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends ConsumerState<MainScreen> {
  @override
  void initState() {
    super.initState();
    
    // 初期化 - 今日のページを開く
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(pageNotifierProvider.notifier).initialize();
    });
  }

  @override
  Widget build(BuildContext context) {
    final pageState = ref.watch(pageNotifierProvider);

    // エラー表示
    if (pageState.errorMessage != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(pageState.errorMessage!),
            backgroundColor: Colors.red,
          ),
        );
      });
    }

    return const AppScaffold();
  }
}
