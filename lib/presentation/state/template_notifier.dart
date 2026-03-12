import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/models/template_type.dart';

/// テンプレート設定を管理するStateNotifier
class TemplateNotifier extends StateNotifier<TemplateType> {
  TemplateNotifier() : super(TemplateType.weeklyLeft);

  /// テンプレートを変更
  void setTemplate(TemplateType template) {
    state = template;
  }
}

/// TemplateNotifier Provider
final templateNotifierProvider = StateNotifierProvider<TemplateNotifier, TemplateType>((ref) {
  return TemplateNotifier();
});
