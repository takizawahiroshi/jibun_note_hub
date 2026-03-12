import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/design_tokens.dart';
import '../../domain/models/template_type.dart';
import 'weekly_left_template.dart';
import 'weekly_vertical_template.dart';
import 'weekly_memo_template.dart';
import 'weekly_block_template.dart';
import 'weekly_grid_template.dart';
import 'two_week_spread_template.dart';
import 'monthly_block_template.dart';
import 'monthly_horizontal_template.dart';
import 'two_month_spread_template.dart';
import 'canvas_layer.dart';
import '../state/page_notifier.dart';
import '../state/template_notifier.dart';

/// ページめくりビュー
class PageTurnView extends ConsumerStatefulWidget {
  const PageTurnView({super.key});

  @override
  ConsumerState<PageTurnView> createState() => _PageTurnViewState();
}

class _PageTurnViewState extends ConsumerState<PageTurnView> {
  final PageController _pageController = PageController(initialPage: 1);
  int _currentPageIndex = 1; // 0=前週, 1=現在週, 2=次週

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pageState = ref.watch(pageNotifierProvider);

    return PageView.builder(
      controller: _pageController,
      onPageChanged: (index) async {
        if (index < _currentPageIndex) {
          // 前週へ
          await ref.read(pageNotifierProvider.notifier).previousWeek();
          _currentPageIndex = 1;
          _pageController.jumpToPage(1);
        } else if (index > _currentPageIndex) {
          // 次週へ
          await ref.read(pageNotifierProvider.notifier).nextWeek();
          _currentPageIndex = 1;
          _pageController.jumpToPage(1);
        }
      },
      itemBuilder: (context, index) {
        // 常に3ページ（前週、現在週、次週）を用意
        final weekStart = index == 0
            ? pageState.currentWeekStart.addWeeks(-1)
            : index == 2
                ? pageState.currentWeekStart.addWeeks(1)
                : pageState.currentWeekStart;

        return _WeekPage(
          weekStartDate: weekStart,
          isCurrentWeek: index == 1,
        );
      },
      itemCount: 3,
    );
  }
}

/// 週ページ
class _WeekPage extends ConsumerWidget {
  final DateKey weekStartDate;
  final bool isCurrentWeek;

  const _WeekPage({
    required this.weekStartDate,
    required this.isCurrentWeek,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final templateType = ref.watch(templateNotifierProvider);

    return Container(
      color: DesignTokens.background,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final canvasSize = Size(constraints.maxWidth, constraints.maxHeight);

          return Stack(
            children: [
              // テンプレート（背景）
              Positioned.fill(
                child: _buildTemplate(templateType, weekStartDate, canvasSize),
              ),

              // キャンバスレイヤー（手書き）
              if (isCurrentWeek)
                Positioned.fill(
                  child: CanvasLayer(
                    canvasSize: canvasSize,
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  /// テンプレートを構築
  Widget _buildTemplate(TemplateType type, DateKey weekStart, Size size) {
    switch (type) {
      case TemplateType.weeklyLeft:
        return WeeklyLeftTemplate(
          weekStartDate: weekStart,
          canvasSize: size,
        );
      case TemplateType.weeklyVertical:
        return WeeklyVerticalTemplate(
          weekStartDate: weekStart,
          canvasSize: size,
        );
      case TemplateType.weeklyMemo:
        return WeeklyMemoTemplate(
          weekStartDate: weekStart,
          canvasSize: size,
        );
      case TemplateType.weeklyBlock:
        return WeeklyBlockTemplate(
          weekStartDate: weekStart,
          canvasSize: size,
        );
      case TemplateType.weeklyGrid:
        return WeeklyGridTemplate(
          weekStartDate: weekStart,
          canvasSize: size,
        );
      case TemplateType.twoWeekSpread:
        return TwoWeekSpreadTemplate(
          weekStartDate: weekStart,
          canvasSize: size,
        );
      case TemplateType.monthlyBlock:
        return MonthlyBlockTemplate(
          weekStartDate: weekStart,
          canvasSize: size,
        );
      case TemplateType.monthlyHorizontal:
        return MonthlyHorizontalTemplate(
          weekStartDate: weekStart,
          canvasSize: size,
        );
      case TemplateType.twoMonthSpread:
        return TwoMonthSpreadTemplate(
          weekStartDate: weekStart,
          canvasSize: size,
        );
    }
  }
}
