import 'package:flutter/material.dart';
import '../../core/theme/design_tokens.dart';
import '../../domain/models/date_key.dart';

/// 見開き2か月テンプレート
class TwoMonthSpreadTemplate extends StatelessWidget {
  final DateKey weekStartDate;
  final Size canvasSize;

  const TwoMonthSpreadTemplate({
    super.key,
    required this.weekStartDate,
    required this.canvasSize,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: canvasSize,
      painter: _TwoMonthSpreadPainter(weekStartDate: weekStartDate),
    );
  }
}

class _TwoMonthSpreadPainter extends CustomPainter {
  final DateKey weekStartDate;

  _TwoMonthSpreadPainter({required this.weekStartDate});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = DesignTokens.border
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    final textPainter = TextPainter(textDirection: TextDirection.ltr);
    final bgPaint = Paint()..color = DesignTokens.surface;
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), bgPaint);

    final halfWidth = size.width / 2;
    
    // 中央線
    canvas.drawLine(
      Offset(halfWidth, 0),
      Offset(halfWidth, size.height),
      paint..strokeWidth = 2.0,
    );

    final monthDate = weekStartDate.toDateTime();
    
    // 左月
    _drawMonth(canvas, size, 0, halfWidth, monthDate, textPainter, paint);
    
    // 右月（次月）
    final nextMonth = DateTime(monthDate.year, monthDate.month + 1, 1);
    _drawMonth(canvas, size, halfWidth, halfWidth, nextMonth, textPainter, paint);
  }

  void _drawMonth(Canvas canvas, Size size, double startX, double width,
                  DateTime month, TextPainter textPainter, Paint paint) {
    // 月表示
    textPainter.text = TextSpan(
      text: '${month.year}年 ${month.month}月',
      style: DesignTokens.titleM,
    );
    textPainter.layout();
    textPainter.paint(canvas, Offset(startX + (width - textPainter.width) / 2, 12));

    const headerHeight = 48.0;
    final daysInMonth = DateTime(month.year, month.month + 1, 0).day;
    final rowHeight = (size.height - headerHeight) / 6;
    final columnWidth = width / 7;

    // グリッド
    for (int i = 0; i <= 6; i++) {
      final y = headerHeight + (i * rowHeight);
      canvas.drawLine(Offset(startX, y), Offset(startX + width, y), paint);
    }

    for (int i = 0; i <= 7; i++) {
      final x = startX + (i * columnWidth);
      canvas.drawLine(Offset(x, headerHeight), Offset(x, size.height), paint);
    }

    // 日付
    int currentDay = 1;
    for (int row = 0; row < 6 && currentDay <= daysInMonth; row++) {
      for (int col = 0; col < 7 && currentDay <= daysInMonth; col++) {
        final x = startX + (col * columnWidth);
        final y = headerHeight + (row * rowHeight);

        textPainter.text = TextSpan(
          text: '$currentDay',
          style: DesignTokens.body,
        );
        textPainter.layout();
        textPainter.paint(canvas, Offset(x + 6, y + 6));
        currentDay++;
      }
    }
  }

  @override
  bool shouldRepaint(_TwoMonthSpreadPainter oldDelegate) =>
      oldDelegate.weekStartDate != weekStartDate;
}
