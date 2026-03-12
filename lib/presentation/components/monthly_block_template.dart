import 'package:flutter/material.dart';
import '../../core/theme/design_tokens.dart';
import '../../domain/models/date_key.dart';

/// マンスリーブロックテンプレート
/// ブロック形式の月間カレンダー
class MonthlyBlockTemplate extends StatelessWidget {
  final DateKey weekStartDate;
  final Size canvasSize;

  const MonthlyBlockTemplate({
    super.key,
    required this.weekStartDate,
    required this.canvasSize,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: canvasSize,
      painter: _MonthlyBlockPainter(weekStartDate: weekStartDate),
    );
  }
}

class _MonthlyBlockPainter extends CustomPainter {
  final DateKey weekStartDate;

  _MonthlyBlockPainter({required this.weekStartDate});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = DesignTokens.border
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    final textPainter = TextPainter(
      textDirection: TextDirection.ltr,
    );

    // 背景
    final bgPaint = Paint()..color = DesignTokens.surface;
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), bgPaint);

    // 月の情報を取得（週の開始日から月を決定）
    final monthDate = weekStartDate.toDateTime();
    final year = monthDate.year;
    final month = monthDate.month;

    // 月の最初の日と最後の日
    final firstDayOfMonth = DateTime(year, month, 1);
    final lastDayOfMonth = DateTime(year, month + 1, 0);

    // ヘッダー高さ
    const headerHeight = 60.0;
    
    // 月・年表示
    textPainter.text = TextSpan(
      text: '$year年 ${month}月',
      style: DesignTokens.titleL,
    );
    textPainter.layout();
    textPainter.paint(
      canvas,
      Offset(
        (size.width - textPainter.width) / 2,
        DesignTokens.spacingL,
      ),
    );

    // 曜日ヘッダー
    const weekdayHeaderHeight = 40.0;
    final weekdayHeaderY = headerHeight;
    
    // 曜日ヘッダー背景
    final weekdayBgPaint = Paint()..color = DesignTokens.surfaceSubtle;
    canvas.drawRect(
      Rect.fromLTWH(0, weekdayHeaderY, size.width, weekdayHeaderHeight),
      weekdayBgPaint,
    );

    final weekdayNames = ['日', '月', '火', '水', '木', '金', '土'];
    final dayColumnWidth = size.width / 7;

    for (int i = 0; i < 7; i++) {
      final x = i * dayColumnWidth;
      
      textPainter.text = TextSpan(
        text: weekdayNames[i],
        style: DesignTokens.body.copyWith(
          color: i == 0 || i == 6 
              ? DesignTokens.danger 
              : DesignTokens.textPrimary,
          fontWeight: FontWeight.w600,
        ),
      );
      textPainter.layout();
      textPainter.paint(
        canvas,
        Offset(
          x + (dayColumnWidth - textPainter.width) / 2,
          weekdayHeaderY + (weekdayHeaderHeight - textPainter.height) / 2,
        ),
      );
    }

    // カレンダーグリッド
    final calendarTop = headerHeight + weekdayHeaderHeight;
    final calendarHeight = size.height - calendarTop;

    // 月の最初の日の曜日（日曜=0）
    final firstWeekday = (firstDayOfMonth.weekday % 7);
    
    // 必要な週数を計算
    final daysInMonth = lastDayOfMonth.day;
    final totalCells = firstWeekday + daysInMonth;
    final weekCount = (totalCells / 7).ceil();
    
    final rowHeight = calendarHeight / weekCount;

    // グリッド線を描画
    // 横線
    for (int i = 0; i <= weekCount; i++) {
      final y = calendarTop + (i * rowHeight);
      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y),
        paint,
      );
    }

    // 縦線
    for (int i = 0; i <= 7; i++) {
      final x = i * dayColumnWidth;
      canvas.drawLine(
        Offset(x, calendarTop),
        Offset(x, size.height),
        paint,
      );
    }

    // 日付を描画
    int currentDay = 1;
    for (int week = 0; week < weekCount; week++) {
      for (int weekday = 0; weekday < 7; weekday++) {
        final cellIndex = week * 7 + weekday;
        
        if (cellIndex >= firstWeekday && currentDay <= daysInMonth) {
          final x = weekday * dayColumnWidth;
          final y = calendarTop + (week * rowHeight);

          // 土日の背景色
          if (weekday == 0 || weekday == 6) {
            final weekendBgPaint = Paint()
              ..color = DesignTokens.danger.withOpacity(0.05);
            canvas.drawRect(
              Rect.fromLTWH(x, y, dayColumnWidth, rowHeight),
              weekendBgPaint,
            );
          }

          // 日付番号
          textPainter.text = TextSpan(
            text: '$currentDay',
            style: DesignTokens.titleM.copyWith(
              color: weekday == 0 || weekday == 6 
                  ? DesignTokens.danger 
                  : DesignTokens.textPrimary,
            ),
          );
          textPainter.layout();
          textPainter.paint(
            canvas,
            Offset(
              x + DesignTokens.spacingS,
              y + DesignTokens.spacingS,
            ),
          );

          currentDay++;
        }
      }
    }
  }

  @override
  bool shouldRepaint(_MonthlyBlockPainter oldDelegate) {
    return oldDelegate.weekStartDate != weekStartDate;
  }
}
