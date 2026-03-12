import 'package:flutter/material.dart';
import '../../core/theme/design_tokens.dart';
import 'top_bar.dart';
import 'page_turn_view.dart';
import 'bottom_toolbar.dart';

/// アプリ全体のレイアウト枠
class AppScaffold extends StatelessWidget {
  const AppScaffold({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DesignTokens.background,
      body: SafeArea(
        child: Column(
          children: [
            // トップバー
            const TopBar(),

            // ページ領域
            const Expanded(
              child: PageTurnView(),
            ),

            // 下部ツールバー
            const BottomToolBar(),
          ],
        ),
      ),
    );
  }
}
