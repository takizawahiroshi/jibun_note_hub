import 'package:flutter/material.dart';
import '../../core/theme/design_tokens.dart';
import '../../domain/models/date_key.dart';

/// 週間ブロックテンプレート
/// ブロック形式で7日間を表示
/// 午前・午後・夜の3ブロック
class WeeklyBlockTemplate extends StatelessWidget {
  final DateKey weekStartDate;
  final Size canvasSize;

  const WeeklyBlockTemplate({
    super.key,
    required this.weekStartDate,
    required this.canvasSize,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: canvasSize,
      painter: _WeeklyBlockPainter(weekStartDate: weekStartDate),
    );
  }
}

class _WeeklyBlockPainter extends CustomPainter {
  final DateKey weekStartDate;

  _WeeklyBlockPainter({required this.weekStartDate});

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

    // 7日分の行
    final rowHeight = size.height / 7;
    // 4列（日付 + 午前 + 午後 + 夜）
    const dateColumnWidth = 100.0;
    final blockColumnWidth = (size.width - dateColumnWidth) / 3;

    final weekdayNames = ['月', '火', '水', '木', '金', '土', '日'];
    final blockLabels = ['午前', '午後', '夜'];

    // ヘッダー行（列ラベル）
    const headerHeight = 40.0;
    
    // ヘッダー背景
    final headerBgPaint = Paint()..color = DesignTokens.surfaceSubtle;
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, headerHeight),
      headerBgPaint,
    );

    // ヘッダー線
    canvas.drawLine(
      Offset(0, headerHeight),
      Offset(size.width, headerHeight),
      paint,
    );

    // 列ラベル
    textPainter.text = TextSpan(
      text: '日付',
      style: DesignTokens.body.copyWith(fontWeight: FontWeight.w600),
    );
    textPainter.layout();
    textPainter.paint(
      canvas,
      Offset(
        (dateColumnWidth - textPainter.width) / 2,
        (headerHeight - textPainter.height) / 2,
      ),
    );

    for (int i = 0; i < 3; i++) {
      final x = dateColumnWidth + (i * blockColumnWidth);
      textPainter.text = TextSpan(
        text: blockLabels[i],
        style: DesignTokens.body.copyWith(fontWeight: FontWeight.w600),
      );
      textPainter.layout();
      textPainter.paint(
        canvas,
        Offset(
          x + (blockColumnWidth - textPainter.width) / 2,
          (headerHeight - textPainter.height) / 2,
        ),
      );
    }

    // 7日分の行を描画
    for (int day = 0; day < 7; day++) {
      final y = headerHeight + (day * rowHeight);
      final date = weekStartDate.addDays(day);
      final dateTime = date.toDateTime();
      final weekdayIndex = dateTime.weekday - 1;

      // 横線
      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y),
        paint,
      );

      // 日付セル背景（土日は色を変える）
      if (weekdayIndex >= 5) {
        final dateCellBgPaint = Paint()
          ..color = DesignTokens.danger.withOpacity(0.05);
        canvas.drawRect(
          Rect.fromLTWH(0, y, dateColumnWidth, rowHeight),
          dateCellBgPaint,
        );
      }

      // 日付テキスト
      final dateText = '${dateTime.month}/${dateTime.day}\n(${weekdayNames[weekdayIndex]})';
      textPainter.text = TextSpan(
        text: dateText,
        style: DesignTokens.body.copyWith(
          color: weekdayIndex >= 5 
              ? DesignTokens.danger 
              : DesignTokens.textPrimary,
          height: 1.4,
        ),
      );
      textPainter.layout();
      textPainter.paint(
        canvas,
        Offset(
          (dateColumnWidth - textPainter.width) / 2,
          y + (rowHeight - textPainter.height) / 2,
        ),
      );
    }

    // 縦線（列の区切り）
    canvas.drawLine(
      Offset(dateColumnWidth, 0),
      Offset(dateColumnWidth, size.height),
      paint,
    );

    for (int i = 1; i < 3; i++) {
      final x = dateColumnWidth + (i * blockColumnWidth);
      canvas.drawLine(
        Offset(x, headerHeight),
        Offset(x, size.height),
        paint,
      );
    }

    // 最後の横線
    canvas.drawLine(
      Offset(0, size.height),
      Offset(size.width, size.height),
      paint,
    );
  }

  @override
  bool shouldRepaint(_WeeklyBlockPainter oldDelegate) {
    return oldDelegate.weekStartDate != weekStartDate;
  }
}
