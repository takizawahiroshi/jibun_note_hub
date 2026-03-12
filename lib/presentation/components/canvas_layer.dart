import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/models/canvas_element.dart';
import '../../domain/models/page_document.dart';
import '../state/page_notifier.dart';
import '../state/tool_notifier.dart';

/// キャンバスレイヤー - 手書き入力とストローク描画
class CanvasLayer extends ConsumerStatefulWidget {
  final Size canvasSize;

  const CanvasLayer({
    super.key,
    required this.canvasSize,
  });

  @override
  ConsumerState<CanvasLayer> createState() => _CanvasLayerState();
}

class _CanvasLayerState extends ConsumerState<CanvasLayer> {
  final List<Offset> _currentStroke = [];
  bool _isDrawing = false;

  @override
  Widget build(BuildContext context) {
    final pageState = ref.watch(pageNotifierProvider);
    final toolState = ref.watch(toolNotifierProvider);

    return GestureDetector(
      onPanStart: (details) {
        setState(() {
          _isDrawing = true;
          _currentStroke.clear();
          _currentStroke.add(details.localPosition);
        });
      },
      onPanUpdate: (details) {
        if (_isDrawing) {
          setState(() {
            _currentStroke.add(details.localPosition);
          });
        }
      },
      onPanEnd: (details) {
        if (_isDrawing && _currentStroke.isNotEmpty) {
          // ストロークを確定して保存
          ref.read(pageNotifierProvider.notifier).addStroke(
                points: List.from(_currentStroke),
                color: toolState.getCurrentColor(),
                width: toolState.getCurrentWidth(),
                isHighlighter: toolState.toolType == ToolType.highlighter,
              );

          setState(() {
            _currentStroke.clear();
            _isDrawing = false;
          });
        }
      },
      child: CustomPaint(
        size: widget.canvasSize,
        painter: _CanvasPainter(
          elements: pageState.document.elements,
          currentStroke: _currentStroke,
          currentColor: toolState.getCurrentColor(),
          currentWidth: toolState.getCurrentWidth(),
        ),
      ),
    );
  }
}

class _CanvasPainter extends CustomPainter {
  final List<CanvasElement> elements;
  final List<Offset> currentStroke;
  final Color currentColor;
  final double currentWidth;

  _CanvasPainter({
    required this.elements,
    required this.currentStroke,
    required this.currentColor,
    required this.currentWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    // 保存済みの要素を描画
    for (final element in elements) {
      element.when(
        stroke: (id, points, colorData, width, isHighlighter, createdAt) {
          _drawStroke(
            canvas,
            points.map((p) => p.toOffset()).toList(),
            colorData.toColor(),
            width,
          );
        },
      );
    }

    // 現在描画中のストロークを描画
    if (currentStroke.isNotEmpty) {
      _drawStroke(canvas, currentStroke, currentColor, currentWidth);
    }
  }

  void _drawStroke(Canvas canvas, List<Offset> points, Color color, double width) {
    if (points.isEmpty) return;

    final paint = Paint()
      ..color = color
      ..strokeWidth = width
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;

    if (points.length == 1) {
      // 単一点の場合は円を描画
      canvas.drawCircle(points[0], width / 2, paint..style = PaintingStyle.fill);
    } else {
      // 複数点の場合はパスを描画
      final path = Path();
      path.moveTo(points[0].dx, points[0].dy);

      for (int i = 1; i < points.length; i++) {
        path.lineTo(points[i].dx, points[i].dy);
      }

      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(_CanvasPainter oldDelegate) {
    return oldDelegate.elements != elements ||
        oldDelegate.currentStroke != currentStroke ||
        oldDelegate.currentColor != currentColor ||
        oldDelegate.currentWidth != currentWidth;
  }
}
