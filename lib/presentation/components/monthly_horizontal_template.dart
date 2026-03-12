import 'package:flutter/material.dart';
import '../../core/theme/design_tokens.dart';
import '../../domain/models/date_key.dart';

/// マンスリーホリゾンタルテンプレート
class MonthlyHorizontalTemplate extends StatelessWidget {
  final DateKey weekStartDate;
  final Size canvasSize;

  const MonthlyHorizontalTemplate({
    super.key,
    required this.weekStartDate,
    required this.canvasSize,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: canvasSize,
      painter: _MonthlyHorizontalPainter(weekStartDate: weekStartDate),
    );
  }
}

class _MonthlyHorizontalPainter extends CustomPainter {
  final DateKey weekStartDate;

  _MonthlyHorizontalPainter({required this.weekStartDate});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = DesignTokens.border
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    final textPainter = TextPainter(textDirection: TextDirection.ltr);
    final bgPaint = Paint()..color = DesignTokens.surface;
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), bgPaint);

    final monthDate = weekStartDate.toDateTime();
    final year = monthDate.year;
    final month = monthDate.month;
    final daysInMonth = DateTime(year, month + 1, 0).day;

    // ヘッダー
    textPainter.text = TextSpan(
      text: '$year年 ${month}月',
      style: DesignTokens.titleL,
    );
    textPainter.layout();
    textPainter.paint(canvas, Offset((size.width - textPainter.width) / 2, 16));

    const headerHeight = 60.0;
    final rowHeight = (size.height - headerHeight) / 5; // 5行で表示

    // グリッド線
    for (int i = 0; i <= 5; i++) {
      final y = headerHeight + (i * rowHeight);
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }

    final columnWidth = size.width / 7;
    for (int i = 0; i <= 7; i++) {
      final x = i * columnWidth;
      canvas.drawLine(Offset(x, headerHeight), Offset(x, size.height), paint);
    }

    // 日付を横長に配置
    int currentDay = 1;
    for (int row = 0; row < 5 && currentDay <= daysInMonth; row++) {
      for (int col = 0; col < 7 && currentDay <= daysInMonth; col++) {
        final x = col * columnWidth;
        final y = headerHeight + (row * rowHeight);

        textPainter.text = TextSpan(
          text: '$currentDay',
          style: DesignTokens.titleM,
        );
        textPainter.layout();
        textPainter.paint(canvas, Offset(x + 8, y + 8));
        currentDay++;
      }
    }
  }

  @override
  bool shouldRepaint(_MonthlyHorizontalPainter oldDelegate) =>
      oldDelegate.weekStartDate != weekStartDate;
}
