import 'package:flutter/material.dart';
import '../../core/theme/design_tokens.dart';
import '../../domain/models/date_key.dart';

/// 見開き2週間テンプレート
class TwoWeekSpreadTemplate extends StatelessWidget {
  final DateKey weekStartDate;
  final Size canvasSize;

  const TwoWeekSpreadTemplate({
    super.key,
    required this.weekStartDate,
    required this.canvasSize,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: canvasSize,
      painter: _TwoWeekSpreadPainter(weekStartDate: weekStartDate),
    );
  }
}

class _TwoWeekSpreadPainter extends CustomPainter {
  final DateKey weekStartDate;

  _TwoWeekSpreadPainter({required this.weekStartDate});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = DesignTokens.border
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    final textPainter = TextPainter(textDirection: TextDirection.ltr);
    final bgPaint = Paint()..color = DesignTokens.surface;
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), bgPaint);

    // 左右に1週間ずつ表示
    final halfWidth = size.width / 2;
    
    // 中央の区切り線
    canvas.drawLine(
      Offset(halfWidth, 0),
      Offset(halfWidth, size.height),
      paint..strokeWidth = 2.0,
    );

    // 左週
    _drawWeek(canvas, size, 0, halfWidth, weekStartDate, textPainter, paint);
    
    // 右週
    _drawWeek(canvas, size, halfWidth, halfWidth, weekStartDate.addWeeks(1), textPainter, paint);
  }

  void _drawWeek(Canvas canvas, Size size, double startX, double width, 
                 DateKey weekStart, TextPainter textPainter, Paint paint) {
    final dayHeight = size.height / 7;
    final weekdayNames = ['月', '火', '水', '木', '金', '土', '日'];

    for (int i = 0; i < 7; i++) {
      final y = i * dayHeight;
      final date = weekStart.addDays(i);
      final dateTime = date.toDateTime();
      final weekdayIndex = dateTime.weekday - 1;

      canvas.drawLine(Offset(startX, y), Offset(startX + width, y), paint);

      textPainter.text = TextSpan(
        text: '${dateTime.month}/${dateTime.day}(${weekdayNames[weekdayIndex]})',
        style: DesignTokens.body.copyWith(
          color: weekdayIndex >= 5 ? DesignTokens.danger : DesignTokens.textPrimary,
        ),
      );
      textPainter.layout();
      textPainter.paint(canvas, Offset(startX + 12, y + 8));
    }
  }

  @override
  bool shouldRepaint(_TwoWeekSpreadPainter oldDelegate) =>
      oldDelegate.weekStartDate != weekStartDate;
}
