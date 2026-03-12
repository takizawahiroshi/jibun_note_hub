import 'package:flutter/material.dart';
import '../../core/theme/design_tokens.dart';
import '../../domain/models/date_key.dart';

/// 週間方眼メモテンプレート
/// 方眼紙スタイルで7日分を表示
class WeeklyGridTemplate extends StatelessWidget {
  final DateKey weekStartDate;
  final Size canvasSize;

  const WeeklyGridTemplate({
    super.key,
    required this.weekStartDate,
    required this.canvasSize,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: canvasSize,
      painter: _WeeklyGridPainter(weekStartDate: weekStartDate),
    );
  }
}

class _WeeklyGridPainter extends CustomPainter {
  final DateKey weekStartDate;

  _WeeklyGridPainter({required this.weekStartDate});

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

    // 方眼のサイズ（5mm方眼相当）
    const gridSize = 20.0;

    final weekdayNames = ['月', '火', '水', '木', '金', '土', '日'];

    // 方眼線の色
    final gridPaint = Paint()
      ..color = DesignTokens.border.withOpacity(0.2)
      ..strokeWidth = 0.5
      ..style = PaintingStyle.stroke;

    // 方眼線を描画
    // 横線
    for (double y = 0; y <= size.height; y += gridSize) {
      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y),
        gridPaint,
      );
    }

    // 縦線
    for (double x = 0; x <= size.width; x += gridSize) {
      canvas.drawLine(
        Offset(x, 0),
        Offset(x, size.height),
        gridPaint,
      );
    }

    // 日付セクションの区切り線（太線）
    for (int i = 0; i <= 7; i++) {
      final y = i * sectionHeight;
      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y),
        paint,
      );

      // 日付ヘッダー
      if (i < 7) {
        final date = weekStartDate.addDays(i);
        final dateTime = date.toDateTime();
        final weekdayIndex = dateTime.weekday - 1;

        // ヘッダー背景
        final headerBgPaint = Paint()
          ..color = weekdayIndex >= 5 
              ? DesignTokens.danger.withOpacity(0.05)
              : DesignTokens.surfaceSubtle;
        
        canvas.drawRect(
          Rect.fromLTWH(0, y, size.width, 40),
          headerBgPaint,
        );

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
          Offset(DesignTokens.spacingL, y + DesignTokens.spacingS),
        );
      }
    }
  }

  @override
  bool shouldRepaint(_WeeklyGridPainter oldDelegate) {
    return oldDelegate.weekStartDate != weekStartDate;
  }
}
