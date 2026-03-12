import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/design_tokens.dart';
import '../../domain/models/template_type.dart';
import '../state/template_notifier.dart';

/// 設定画面
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentTemplate = ref.watch(templateNotifierProvider);

    return Scaffold(
      backgroundColor: DesignTokens.background,
      appBar: AppBar(
        title: Text('設定', style: DesignTokens.titleM),
        backgroundColor: DesignTokens.surface,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(DesignTokens.spacingL),
        children: [
          // テンプレート選択セクション
          Text(
            'テンプレート',
            style: DesignTokens.titleM,
          ),
          const SizedBox(height: DesignTokens.spacingS),
          Text(
            '手帳のレイアウトを選択してください',
            style: DesignTokens.caption,
          ),
          const SizedBox(height: DesignTokens.spacingL),

          // テンプレート一覧
          ...TemplateType.values.map((template) {
            final isSelected = template == currentTemplate;
            final isImplemented = true; // すべて実装済み

            return Padding(
              padding: const EdgeInsets.only(bottom: DesignTokens.spacingM),
              child: _TemplateCard(
                template: template,
                isSelected: isSelected,
                isImplemented: isImplemented,
                onTap: () {
                  ref.read(templateNotifierProvider.notifier).setTemplate(template);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('${template.displayName}に変更しました'),
                      duration: const Duration(seconds: 2),
                    ),
                  );
                },
              ),
            );
          }).toList(),
        ],
      ),
    );
  }
}

/// テンプレートカード
class _TemplateCard extends StatelessWidget {
  final TemplateType template;
  final bool isSelected;
  final bool isImplemented;
  final VoidCallback? onTap;

  const _TemplateCard({
    required this.template,
    required this.isSelected,
    required this.isImplemented,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: DesignTokens.borderRadiusM,
      child: Container(
        padding: const EdgeInsets.all(DesignTokens.spacingL),
        decoration: BoxDecoration(
          color: isSelected ? DesignTokens.accentSubtle : DesignTokens.surface,
          borderRadius: DesignTokens.borderRadiusM,
          border: Border.all(
            color: isSelected ? DesignTokens.accent : DesignTokens.border,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            // アイコン
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: isSelected 
                    ? DesignTokens.accent.withOpacity(0.1)
                    : DesignTokens.surfaceSubtle,
                borderRadius: DesignTokens.borderRadiusS,
              ),
              child: Icon(
                _getTemplateIcon(template),
                color: isSelected 
                    ? DesignTokens.accent 
                    : DesignTokens.textSecondary,
                size: DesignTokens.iconSize + 4,
              ),
            ),

            const SizedBox(width: DesignTokens.spacingL),

            // テキスト
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        template.displayName,
                        style: DesignTokens.body.copyWith(
                          fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                          color: isImplemented 
                              ? DesignTokens.textPrimary 
                              : DesignTokens.textTertiary,
                        ),
                      ),
                      if (!isImplemented) ...[
                        const SizedBox(width: DesignTokens.spacingS),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: DesignTokens.spacingS,
                            vertical: DesignTokens.spacingXs,
                          ),
                          decoration: BoxDecoration(
                            color: DesignTokens.textTertiary.withOpacity(0.1),
                            borderRadius: DesignTokens.borderRadiusS,
                          ),
                          child: Text(
                            '近日公開',
                            style: DesignTokens.caption.copyWith(
                              fontSize: 10,
                              color: DesignTokens.textTertiary,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: DesignTokens.spacingXs),
                  Text(
                    template.description,
                    style: DesignTokens.caption.copyWith(
                      color: isImplemented 
                          ? DesignTokens.textSecondary 
                          : DesignTokens.textTertiary,
                    ),
                  ),
                ],
              ),
            ),

            // 選択インジケーター
            if (isSelected)
              Icon(
                Icons.check_circle,
                color: DesignTokens.accent,
                size: DesignTokens.iconSize,
              ),
          ],
        ),
      ),
    );
  }

  IconData _getTemplateIcon(TemplateType template) {
    switch (template) {
      case TemplateType.weeklyLeft:
        return Icons.view_sidebar;
      case TemplateType.weeklyVertical:
        return Icons.view_column;
      case TemplateType.weeklyMemo:
        return Icons.note;
      case TemplateType.weeklyBlock:
        return Icons.grid_on;
      case TemplateType.weeklyGrid:
        return Icons.grid_4x4;
      case TemplateType.twoWeekSpread:
        return Icons.view_week;
      case TemplateType.monthlyBlock:
        return Icons.calendar_view_month;
      case TemplateType.monthlyHorizontal:
        return Icons.calendar_view_week;
      case TemplateType.twoMonthSpread:
        return Icons.date_range;
    }
  }
}
