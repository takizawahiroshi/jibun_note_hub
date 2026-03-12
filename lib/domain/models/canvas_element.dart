import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/material.dart';
import 'shape_type.dart';
import 'sticker_type.dart';

part 'canvas_element.freezed.dart';
part 'canvas_element.g.dart';

/// キャンバス要素のタイプ
enum ElementType {
  stroke,
  shape,
  sticker,
  photo,
  text,
}

/// キャンバス要素の抽象基底クラス
@freezed
class CanvasElement with _$CanvasElement {
  const factory CanvasElement.stroke({
    required String id,
    required List<OffsetData> points,
    required ColorData color,
    required double width,
    required bool isHighlighter,
    required DateTime createdAt,
  }) = StrokeElement;

  const factory CanvasElement.shape({
    required String id,
    required ShapeType shapeType,
    required OffsetData position,
    required double width,
    required double height,
    required ColorData strokeColor,
    required double strokeWidth,
    ColorData? fillColor,
    required double rotation,
    required DateTime createdAt,
  }) = ShapeElement;

  const factory CanvasElement.sticker({
    required String id,
    required StickerType stickerType,
    required OffsetData position,
    required double size,
    required double rotation,
    required DateTime createdAt,
  }) = StickerElement;

  const CanvasElement._();

  factory CanvasElement.fromJson(Map<String, dynamic> json) => 
      _$CanvasElementFromJson(json);

  /// 要素のタイプを取得
  ElementType get type => map(
        stroke: (_) => ElementType.stroke,
        shape: (_) => ElementType.shape,
        sticker: (_) => ElementType.sticker,
      );
}

/// Offsetのシリアライズ可能な表現
@freezed
class OffsetData with _$OffsetData {
  const factory OffsetData({
    required double dx,
    required double dy,
  }) = _OffsetData;

  const OffsetData._();

  factory OffsetData.fromJson(Map<String, dynamic> json) => 
      _$OffsetDataFromJson(json);

  factory OffsetData.fromOffset(Offset offset) {
    return OffsetData(dx: offset.dx, dy: offset.dy);
  }

  Offset toOffset() {
    return Offset(dx, dy);
  }
}

/// Colorのシリアライズ可能な表現
@freezed
class ColorData with _$ColorData {
  const factory ColorData({
    required int value,
  }) = _ColorData;

  const ColorData._();

  factory ColorData.fromJson(Map<String, dynamic> json) => 
      _$ColorDataFromJson(json);

  factory ColorData.fromColor(Color color) {
    return ColorData(value: color.value);
  }

  Color toColor() {
    return Color(value);
  }
}
