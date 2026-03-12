import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/models/tool_state.dart';

/// ツール状態を管理するStateNotifier
class ToolNotifier extends StateNotifier<ToolState> {
  ToolNotifier() : super(ToolState.initial());

  /// ツールタイプを変更
  void setToolType(ToolType toolType) {
    state = state.copyWith(toolType: toolType);
  }

  /// ペン色を変更
  void setPenColor(PenColor color) {
    state = state.copyWith(
      penColor: color,
      toolType: ToolType.pen,
    );
  }

  /// 蛍光ペン色を変更
  void setHighlighterColor(HighlighterColor color) {
    state = state.copyWith(
      highlighterColor: color,
      toolType: ToolType.highlighter,
    );
  }

  /// ペン太さを変更
  void setPenWidth(PenWidth width) {
    state = state.copyWith(penWidth: width);
  }
}

/// ToolNotifier Provider
final toolNotifierProvider = StateNotifierProvider<ToolNotifier, ToolState>((ref) {
  return ToolNotifier();
});
