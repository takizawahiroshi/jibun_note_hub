import 'package:flutter/material.dart';
import '../../core/theme/design_tokens.dart';
import '../../domain/models/date_key.dart';

/// 週間レフトテンプレート
/// 左側: 時間軸（6:00-24:00）
/// 右側: メモ欄
class WeeklyLeftTemplate extends StatelessWidget {
  final DateKey weekStartDate;
  final Size canvasSize;

  const WeeklyLeftTemplate({
    super.key,
    required this.weekStartDate,
    required this.canvasSize,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: canvasSize,
      painter: _WeeklyLeftPainter(weekStartDate: weekStartDate),
    );
  }
}

class _WeeklyLeftPainter extends CustomPainter {
  final DateKey weekStartDate;

  _WeeklyLeftPainter({required this.weekStartDate});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = DesignTokens.border
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    final textPainter = TextPainter(
      textDirection: TextDirection.ltr,
    );

    // 左右の分割位置（左70%が時間軸、右30%がメモ）
    final dividerX = size.width * 0.7;

    // 縦の分割（7日分）
    final dayHeight = size.height / 7;

    // 背景
    final bgPaint = Paint()..color = DesignTokens.surface;
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), bgPaint);

    // 横線（日付の区切り）
    for (int i = 0; i <= 7; i++) {
      final y = i * dayHeight;
      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y),
        paint,
      );

      // 日付ヘッダー
      if (i < 7) {
        final date = weekStartDate.addDays(i);
        final dateTime = date.toDateTime();
        final weekdayNames = ['月', '火', '水', '木', '金', '土', '日'];
        final weekdayIndex = dateTime.weekday - 1;
        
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

    // 縦の中央線（時間軸とメモの境界）
    canvas.drawLine(
      Offset(dividerX, 0),
      Offset(dividerX, size.height),
      paint,
    );

    // 時間軸の描画（左側）
    _drawTimeAxis(canvas, size, dividerX, dayHeight, textPainter);

    // メモ欄のラベル（右側上部）
    textPainter.text = TextSpan(
      text: 'メモ',
      style: DesignTokens.caption,
    );
    textPainter.layout();
    textPainter.paint(
      canvas,
      Offset(dividerX + DesignTokens.spacingL, DesignTokens.spacingS),
    );
  }

  void _drawTimeAxis(
    Canvas canvas,
    Size size,
    double dividerX,
    double dayHeight,
    TextPainter textPainter,
  ) {
    final paint = Paint()
      ..color = DesignTokens.border.withOpacity(0.3)
      ..strokeWidth = 0.5
      ..style = PaintingStyle.stroke;

    // 各日の時間軸（6:00-24:00、1時間刻み）
    for (int day = 0; day < 7; day++) {
      final dayTop = day * dayHeight + 40; // ヘッダー分のオフセット
      final dayBottom = (day + 1) * dayHeight;
      final timeRangeHeight = dayBottom - dayTop;
      final hourCount = 18; // 6:00-24:00 = 18時間
      final hourHeight = timeRangeHeight / hourCount;

      for (int hour = 0; hour <= hourCount; hour++) {
        final y = dayTop + (hour * hourHeight);
        
        // 時間の線
        if (y < dayBottom) {
          canvas.drawLine(
            Offset(DesignTokens.spacingL, y),
            Offset(dividerX - DesignTokens.spacingS, y),
            paint,
          );

          // 時刻ラベル（2時間刻み）
          if (hour % 2 == 0 && hour < hourCount) {
            final timeHour = 6 + hour;
            textPainter.text = TextSpan(
              text: '$timeHour:00',
              style: DesignTokens.caption,
            );
            textPainter.layout();
            textPainter.paint(
              canvas,
              Offset(DesignTokens.spacingL + 4, y - 6),
            );
          }
        }
      }
    }
  }

  @override
  bool shouldRepaint(_WeeklyLeftPainter oldDelegate) {
    return oldDelegate.weekStartDate != weekStartDate;
  }
}
