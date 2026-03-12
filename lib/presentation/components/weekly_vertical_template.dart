import 'package:flutter/material.dart';
import '../../core/theme/design_tokens.dart';
import '../../domain/models/date_key.dart';

/// 週間バーチカルテンプレート
/// 縦軸: 時間（6:00-24:00）
/// 横軸: 曜日（月〜日）
class WeeklyVerticalTemplate extends StatelessWidget {
  final DateKey weekStartDate;
  final Size canvasSize;

  const WeeklyVerticalTemplate({
    super.key,
    required this.weekStartDate,
    required this.canvasSize,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: canvasSize,
      painter: _WeeklyVerticalPainter(weekStartDate: weekStartDate),
    );
  }
}

class _WeeklyVerticalPainter extends CustomPainter {
  final DateKey weekStartDate;

  _WeeklyVerticalPainter({required this.weekStartDate});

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

    // ヘッダー高さ
    const headerHeight = 48.0;
    
    // 左側の時刻表示幅
    const timeColumnWidth = 60.0;

    // 7日分の列幅（残りの幅を7分割）
    final dayColumnWidth = (size.width - timeColumnWidth) / 7;

    // ヘッダーの区切り線
    canvas.drawLine(
      Offset(0, headerHeight),
      Offset(size.width, headerHeight),
      paint,
    );

    // 曜日ヘッダーを描画
    _drawDayHeaders(
      canvas,
      size,
      timeColumnWidth,
      dayColumnWidth,
      headerHeight,
      textPainter,
    );

    // 時間軸を描画
    _drawTimeAxis(
      canvas,
      size,
      timeColumnWidth,
      headerHeight,
      textPainter,
      paint,
    );

    // 縦線（日付の区切り）
    for (int i = 0; i <= 7; i++) {
      final x = timeColumnWidth + (i * dayColumnWidth);
      canvas.drawLine(
        Offset(x, 0),
        Offset(x, size.height),
        paint,
      );
    }
  }

  void _drawDayHeaders(
    Canvas canvas,
    Size size,
    double timeColumnWidth,
    double dayColumnWidth,
    double headerHeight,
    TextPainter textPainter,
  ) {
    final weekdayNames = ['月', '火', '水', '木', '金', '土', '日'];

    for (int i = 0; i < 7; i++) {
      final date = weekStartDate.addDays(i);
      final dateTime = date.toDateTime();
      final weekdayIndex = dateTime.weekday - 1;

      final x = timeColumnWidth + (i * dayColumnWidth);
      
      // 日付テキスト（例: 1/20）
      final dateText = '${dateTime.month}/${dateTime.day}';
      textPainter.text = TextSpan(
        text: dateText,
        style: DesignTokens.body.copyWith(
          color: weekdayIndex >= 5 
              ? DesignTokens.danger 
              : DesignTokens.textPrimary,
        ),
      );
      textPainter.layout();
      textPainter.paint(
        canvas,
        Offset(
          x + (dayColumnWidth - textPainter.width) / 2,
          DesignTokens.spacingS,
        ),
      );

      // 曜日テキスト（例: 月）
      textPainter.text = TextSpan(
        text: '(${weekdayNames[weekdayIndex]})',
        style: DesignTokens.caption.copyWith(
          color: weekdayIndex >= 5 
              ? DesignTokens.danger 
              : DesignTokens.textSecondary,
        ),
      );
      textPainter.layout();
      textPainter.paint(
        canvas,
        Offset(
          x + (dayColumnWidth - textPainter.width) / 2,
          DesignTokens.spacingS + 20,
        ),
      );
    }
  }

  void _drawTimeAxis(
    Canvas canvas,
    Size size,
    double timeColumnWidth,
    double headerHeight,
    TextPainter textPainter,
    Paint paint,
  ) {
    // 時間軸（6:00-24:00、1時間刻み）
    const startHour = 6;
    const endHour = 24;
    const hourCount = endHour - startHour;

    final availableHeight = size.height - headerHeight;
    final hourHeight = availableHeight / hourCount;

    for (int hour = 0; hour <= hourCount; hour++) {
      final y = headerHeight + (hour * hourHeight);
      
      // 時間の線（薄い線）
      final linePaint = Paint()
        ..color = DesignTokens.border.withOpacity(hour % 2 == 0 ? 0.6 : 0.3)
        ..strokeWidth = hour % 2 == 0 ? 1.0 : 0.5
        ..style = PaintingStyle.stroke;

      canvas.drawLine(
        Offset(timeColumnWidth, y),
        Offset(size.width, y),
        linePaint,
      );

      // 時刻ラベル
      if (hour < hourCount) {
        final timeHour = startHour + hour;
        textPainter.text = TextSpan(
          text: '$timeHour:00',
          style: DesignTokens.caption,
        );
        textPainter.layout();
        textPainter.paint(
          canvas,
          Offset(
            DesignTokens.spacingS,
            y + DesignTokens.spacingXs,
          ),
        );
      }
    }
  }

  @override
  bool shouldRepaint(_WeeklyVerticalPainter oldDelegate) {
    return oldDelegate.weekStartDate != weekStartDate;
  }
}
