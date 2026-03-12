import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/canvas_element.dart';
import '../models/page_document.dart';

/// ストローク（手書き）を追加するユースケース
class AddStrokeUseCase {
  final _uuid = const Uuid();

  /// ストロークを追加
  PageDocument execute({
    required PageDocument currentDocument,
    required List<Offset> points,
    required Color color,
    required double width,
    required bool isHighlighter,
  }) {
    final stroke = CanvasElement.stroke(
      id: _uuid.v4(),
      points: points.map((p) => OffsetData.fromOffset(p)).toList(),
      color: ColorData.fromColor(color),
      width: width,
      isHighlighter: isHighlighter,
      createdAt: DateTime.now(),
    );

    return currentDocument.addElement(stroke);
  }
}
