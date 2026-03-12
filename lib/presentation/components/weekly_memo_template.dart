import 'package:flutter/material.dart';
import '../../core/theme/design_tokens.dart';
import '../../domain/models/date_key.dart';

/// 週間メモテンプレート
/// 時間軸なし、自由記入スペース
/// 7日分のセクションに分割
class WeeklyMemoTemplate extends StatelessWidget {
  final DateKey weekStartDate;
  final Size canvasSize;

  const WeeklyMemoTemplate({
    super.key,
    required this.weekStartDate,
    required this.canvasSize,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: canvasSize,
      painter: _WeeklyMemoPainter(weekStartDate: weekStartDate),
    );
  }
}

class _WeeklyMemoPainter extends CustomPainter {
  final DateKey weekStartDate;

  _WeeklyMemoPainter({required this.weekStartDate});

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

    // 7日分のセクション高さ
    final sectionHeight = size.height / 7;

    final weekdayNames = ['月', '火', '水', '木', '金', '土', '日'];

    for (int i = 0; i < 7; i++) {
      final y = i * sectionHeight;
      final date = weekStartDate.addDays(i);
      final dateTime = date.toDateTime();
      final weekdayIndex = dateTime.weekday - 1;

      // 横線（日付の区切り）
      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y),
        paint,
      );

      // 日付ヘッダー
      final headerText = '${dateTime.month}/${dateTime.day}(${weekdayNames[weekdayIndex]})';
      
      textPainter.text = TextSpan(
        text: headerText,
        style: DesignTokens.titleM.copyWith(
          color: weekdayIndex >= 5 
              ? DesignTokens.danger 
              : DesignTokens.textPrimary,
        ),
      );
      textPainter.layout();
      textPainter.paint(
        canvas,
        Offset(DesignTokens.spacingL, y + DesignTokens.spacingM),
      );

      // メモエリアの薄いグリッド線（ガイド用）
      final memoStartY = y + 48;
      final memoEndY = (i < 6) ? (i + 1) * sectionHeight : size.height;
      final gridPaint = Paint()
        ..color = DesignTokens.border.withOpacity(0.15)
        ..strokeWidth = 0.5
        ..style = PaintingStyle.stroke;

      // 横線（5本程度）
      final gridLineCount = 5;
      final gridLineSpacing = (memoEndY - memoStartY) / (gridLineCount + 1);
      
      for (int j = 1; j <= gridLineCount; j++) {
        final gridY = memoStartY + (j * gridLineSpacing);
        canvas.drawLine(
          Offset(DesignTokens.spacingL, gridY),
          Offset(size.width - DesignTokens.spacingL, gridY),
          gridPaint,
        );
      }
    }

    // 最後の横線
    canvas.drawLine(
      Offset(0, size.height),
      Offset(size.width, size.height),
      paint,
    );
  }

  @override
  bool shouldRepaint(_WeeklyMemoPainter oldDelegate) {
    return oldDelegate.weekStartDate != weekStartDate;
  }
}
