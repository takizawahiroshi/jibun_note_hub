import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/design_tokens.dart';
import '../state/page_notifier.dart';
import '../screens/settings_screen.dart';

/// トップバー - 日付表示とナビゲーション
class TopBar extends ConsumerWidget {
  const TopBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pageState = ref.watch(pageNotifierProvider);
    final weekStart = pageState.currentWeekStart;
    final weekEnd = weekStart.addDays(6);

    return Container(
      height: DesignTokens.topBarHeight,
      decoration: BoxDecoration(
        color: DesignTokens.surface,
        border: Border(
          bottom: BorderSide(
            color: DesignTokens.border,
            width: 1,
          ),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: DesignTokens.spacingL,
        ),
        child: Row(
          children: [
            // 前週ボタン
            IconButton(
              icon: const Icon(Icons.chevron_left),
              iconSize: DesignTokens.iconSize,
              color: DesignTokens.textPrimary,
              onPressed: () {
                ref.read(pageNotifierProvider.notifier).previousWeek();
              },
            ),
            
            const SizedBox(width: DesignTokens.spacingS),

            // 日付範囲表示
            Expanded(
              child: Center(
                child: Text(
                  '${weekStart.toDisplayString()} - ${weekEnd.toDisplayString()}',
                  style: DesignTokens.titleM,
                ),
              ),
            ),

            const SizedBox(width: DesignTokens.spacingS),

            // 次週ボタン
            IconButton(
              icon: const Icon(Icons.chevron_right),
              iconSize: DesignTokens.iconSize,
              color: DesignTokens.textPrimary,
              onPressed: () {
                ref.read(pageNotifierProvider.notifier).nextWeek();
              },
            ),

            const SizedBox(width: DesignTokens.spacingS),

            // 今日へ戻るボタン
            TextButton(
              onPressed: () {
                ref.read(pageNotifierProvider.notifier).initialize();
              },
              style: TextButton.styleFrom(
                foregroundColor: DesignTokens.accent,
                padding: const EdgeInsets.symmetric(
                  horizontal: DesignTokens.spacingM,
                ),
              ),
              child: const Text('今日'),
            ),

            const SizedBox(width: DesignTokens.spacingS),

            // 設定ボタン
            IconButton(
              icon: const Icon(Icons.settings),
              iconSize: DesignTokens.iconSize,
              color: DesignTokens.textSecondary,
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => const SettingsScreen(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
