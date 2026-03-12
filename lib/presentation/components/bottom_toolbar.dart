import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/design_tokens.dart';
import '../../domain/models/tool_state.dart';
import '../state/tool_notifier.dart';
import '../state/page_notifier.dart';

/// 下部ツールバー
class BottomToolBar extends ConsumerWidget {
  const BottomToolBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final toolState = ref.watch(toolNotifierProvider);
    final pageNotifier = ref.read(pageNotifierProvider.notifier);

    return Container(
      height: DesignTokens.toolBarHeight,
      decoration: BoxDecoration(
        color: DesignTokens.surfaceSubtle,
        border: Border(
          top: BorderSide(
            color: DesignTokens.border,
            width: 1,
          ),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: DesignTokens.spacingL,
          vertical: DesignTokens.spacingS,
        ),
        child: Row(
          children: [
            // Undoボタン
            _ToolButton(
              icon: Icons.undo,
              label: 'Undo',
              onPressed: pageNotifier.canUndo
                  ? () => pageNotifier.undo()
                  : null,
            ),

            const SizedBox(width: DesignTokens.spacingS),

            // Redoボタン
            _ToolButton(
              icon: Icons.redo,
              label: 'Redo',
              onPressed: pageNotifier.canRedo
                  ? () => pageNotifier.redo()
                  : null,
            ),

            const SizedBox(width: DesignTokens.spacingXl),

            // ペンツール
            _ToolSegment(
              label: 'ペン',
              isSelected: toolState.toolType == ToolType.pen,
              onTap: () {
                ref.read(toolNotifierProvider.notifier).setToolType(ToolType.pen);
              },
            ),

            const SizedBox(width: DesignTokens.spacingS),

            // 蛍光ペンツール
            _ToolSegment(
              label: '蛍光',
              isSelected: toolState.toolType == ToolType.highlighter,
              onTap: () {
                ref.read(toolNotifierProvider.notifier).setToolType(ToolType.highlighter);
              },
            ),

            const Spacer(),

            // 色・太さ設定エリア
            if (toolState.toolType == ToolType.pen) ...[
              _ColorSelector(
                colors: const [PenColor.black, PenColor.red, PenColor.blue],
                selectedColor: toolState.penColor,
                onColorSelected: (color) {
                  ref.read(toolNotifierProvider.notifier).setPenColor(color);
                },
              ),
              const SizedBox(width: DesignTokens.spacingM),
              _WidthSelector(
                selectedWidth: toolState.penWidth,
                onWidthSelected: (width) {
                  ref.read(toolNotifierProvider.notifier).setPenWidth(width);
                },
              ),
            ] else if (toolState.toolType == ToolType.highlighter) ...[
              _HighlighterColorSelector(
                colors: const [
                  HighlighterColor.yellow,
                  HighlighterColor.pink,
                ],
                selectedColor: toolState.highlighterColor,
                onColorSelected: (color) {
                  ref.read(toolNotifierProvider.notifier).setHighlighterColor(color);
                },
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// ツールボタン
class _ToolButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback? onPressed;

  const _ToolButton({
    required this.icon,
    required this.label,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null;

    return InkWell(
      onTap: onPressed,
      borderRadius: DesignTokens.borderRadiusM,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: DesignTokens.spacingM,
          vertical: DesignTokens.spacingS,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: DesignTokens.iconSize,
              color: enabled 
                  ? DesignTokens.textPrimary 
                  : DesignTokens.textTertiary,
            ),
            const SizedBox(width: DesignTokens.spacingXs),
            Text(
              label,
              style: DesignTokens.caption.copyWith(
                color: enabled 
                    ? DesignTokens.textPrimary 
                    : DesignTokens.textTertiary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// ツールセグメント
class _ToolSegment extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _ToolSegment({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: DesignTokens.borderRadiusM,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: DesignTokens.spacingL,
          vertical: DesignTokens.spacingS,
        ),
        decoration: BoxDecoration(
          color: isSelected ? DesignTokens.accentSubtle : Colors.transparent,
          borderRadius: DesignTokens.borderRadiusM,
          border: Border.all(
            color: isSelected ? DesignTokens.accent : DesignTokens.border,
            width: 1,
          ),
        ),
        child: Text(
          label,
          style: DesignTokens.body.copyWith(
            color: isSelected 
                ? DesignTokens.accent 
                : DesignTokens.textSecondary,
          ),
        ),
      ),
    );
  }
}

/// ペン色セレクター
class _ColorSelector extends StatelessWidget {
  final List<PenColor> colors;
  final PenColor selectedColor;
  final Function(PenColor) onColorSelected;

  const _ColorSelector({
    required this.colors,
    required this.selectedColor,
    required this.onColorSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: colors.map((color) {
        final isSelected = color == selectedColor;
        return Padding(
          padding: const EdgeInsets.only(right: DesignTokens.spacingS),
          child: InkWell(
            onTap: () => onColorSelected(color),
            borderRadius: DesignTokens.borderRadiusS,
            child: Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: _getPenColor(color),
                borderRadius: DesignTokens.borderRadiusS,
                border: Border.all(
                  color: isSelected ? DesignTokens.accent : DesignTokens.border,
                  width: isSelected ? 2 : 1,
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Color _getPenColor(PenColor color) {
    switch (color) {
      case PenColor.black:
        return DesignTokens.inkBlack;
      case PenColor.red:
        return DesignTokens.inkRed;
      case PenColor.blue:
        return DesignTokens.inkBlue;
    }
  }
}

/// 蛍光ペン色セレクター
class _HighlighterColorSelector extends StatelessWidget {
  final List<HighlighterColor> colors;
  final HighlighterColor selectedColor;
  final Function(HighlighterColor) onColorSelected;

  const _HighlighterColorSelector({
    required this.colors,
    required this.selectedColor,
    required this.onColorSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: colors.map((color) {
        final isSelected = color == selectedColor;
        return Padding(
          padding: const EdgeInsets.only(right: DesignTokens.spacingS),
          child: InkWell(
            onTap: () => onColorSelected(color),
            borderRadius: DesignTokens.borderRadiusS,
            child: Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: _getHighlighterColor(color),
                borderRadius: DesignTokens.borderRadiusS,
                border: Border.all(
                  color: isSelected ? DesignTokens.accent : DesignTokens.border,
                  width: isSelected ? 2 : 1,
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Color _getHighlighterColor(HighlighterColor color) {
    switch (color) {
      case HighlighterColor.yellow:
        return DesignTokens.highlighterYellow;
      case HighlighterColor.pink:
        return DesignTokens.highlighterPink;
    }
  }
}

/// ペン太さセレクター
class _WidthSelector extends StatelessWidget {
  final PenWidth selectedWidth;
  final Function(PenWidth) onWidthSelected;

  const _WidthSelector({
    required this.selectedWidth,
    required this.onWidthSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _WidthButton(
          width: PenWidth.thin,
          label: '細',
          isSelected: selectedWidth == PenWidth.thin,
          onTap: () => onWidthSelected(PenWidth.thin),
        ),
        const SizedBox(width: DesignTokens.spacingXs),
        _WidthButton(
          width: PenWidth.normal,
          label: '中',
          isSelected: selectedWidth == PenWidth.normal,
          onTap: () => onWidthSelected(PenWidth.normal),
        ),
        const SizedBox(width: DesignTokens.spacingXs),
        _WidthButton(
          width: PenWidth.thick,
          label: '太',
          isSelected: selectedWidth == PenWidth.thick,
          onTap: () => onWidthSelected(PenWidth.thick),
        ),
      ],
    );
  }
}

class _WidthButton extends StatelessWidget {
  final PenWidth width;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _WidthButton({
    required this.width,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: DesignTokens.borderRadiusS,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: DesignTokens.spacingM,
          vertical: DesignTokens.spacingS,
        ),
        decoration: BoxDecoration(
          color: isSelected ? DesignTokens.accentSubtle : Colors.transparent,
          borderRadius: DesignTokens.borderRadiusS,
          border: Border.all(
            color: isSelected ? DesignTokens.accent : DesignTokens.border,
            width: 1,
          ),
        ),
        child: Text(
          label,
          style: DesignTokens.caption.copyWith(
            color: isSelected 
                ? DesignTokens.accent 
                : DesignTokens.textSecondary,
          ),
        ),
      ),
    );
  }
}
