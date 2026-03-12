import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/material.dart';
import 'shape_type.dart';
import 'sticker_type.dart';

part 'tool_state.freezed.dart';

/// ツールのタイプ
enum ToolType {
  pen,
  highlighter,
  eraser,
  shape,
  sticker,
}

/// ペンの色
enum PenColor {
  black,
  red,
  blue,
}

/// 蛍光ペンの色
enum HighlighterColor {
  yellow,
  pink,
}

/// ペンの太さ
enum PenWidth {
  thin,
  normal,
  thick,
}

/// ツールの状態
@freezed
class ToolState with _$ToolState {
  const factory ToolState({
    required ToolType toolType,
    required PenColor penColor,
    required HighlighterColor highlighterColor,
    required PenWidth penWidth,
    required ShapeType selectedShape,
    required StickerType selectedSticker,
  }) = _ToolState;

  const ToolState._();

  /// デフォルト状態
  factory ToolState.initial() {
    return const ToolState(
      toolType: ToolType.pen,
      penColor: PenColor.black,
      highlighterColor: HighlighterColor.yellow,
      penWidth: PenWidth.normal,
      selectedShape: ShapeType.rectangle,
      selectedSticker: StickerType.circle,
    );
  }

  /// 現在の色をColorオブジェクトとして取得
  Color getCurrentColor() {
    switch (toolType) {
      case ToolType.pen:
        return _getPenColorValue(penColor);
      case ToolType.highlighter:
        return _getHighlighterColorValue(highlighterColor);
      case ToolType.eraser:
        return Colors.white;
    }
  }

  /// 現在の線幅を取得
  double getCurrentWidth() {
    if (toolType == ToolType.highlighter) {
      return 12.0; // 蛍光ペンは太さ固定
    }
    
    switch (penWidth) {
      case PenWidth.thin:
        return 1.5;
      case PenWidth.normal:
        return 3.0;
      case PenWidth.thick:
        return 5.0;
    }
  }

  /// ペン色の実際のColor値を取得
  Color _getPenColorValue(PenColor color) {
    switch (color) {
      case PenColor.black:
        return const Color(0xFF111827);
      case PenColor.red:
        return const Color(0xFFDC2626);
      case PenColor.blue:
        return const Color(0xFF2563EB);
    }
  }

  /// 蛍光ペン色の実際のColor値を取得（半透明）
  Color _getHighlighterColorValue(HighlighterColor color) {
    switch (color) {
      case HighlighterColor.yellow:
        return const Color(0xFFFDE047).withOpacity(0.4);
      case HighlighterColor.pink:
        return const Color(0xFFFDA4AF).withOpacity(0.4);
    }
  }
}
