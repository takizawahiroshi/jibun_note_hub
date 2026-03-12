/// テンプレートの種別
enum TemplateType {
  /// 週間レフト
  weeklyLeft,
  
  /// 週間バーチカル
  weeklyVertical,
  
  /// 週間メモ
  weeklyMemo,
  
  /// 週間ブロック
  weeklyBlock,
  
  /// 週間方眼メモ
  weeklyGrid,
  
  /// 見開き2週間（マルチタスク）
  twoWeekSpread,
  
  /// マンスリーブロック
  monthlyBlock,
  
  /// マンスリーホリゾンタル
  monthlyHorizontal,
  
  /// 見開き2か月
  twoMonthSpread,
}

extension TemplateTypeExtension on TemplateType {
  /// 表示名
  String get displayName {
    switch (this) {
      case TemplateType.weeklyLeft:
        return '週間レフト';
      case TemplateType.weeklyVertical:
        return '週間バーチカル';
      case TemplateType.weeklyMemo:
        return '週間メモ';
      case TemplateType.weeklyBlock:
        return '週間ブロック';
      case TemplateType.weeklyGrid:
        return '週間方眼メモ';
      case TemplateType.twoWeekSpread:
        return '見開き2週間';
      case TemplateType.monthlyBlock:
        return 'マンスリーブロック';
      case TemplateType.monthlyHorizontal:
        return 'マンスリーホリゾンタル';
      case TemplateType.twoMonthSpread:
        return '見開き2か月';
    }
  }

  /// 説明
  String get description {
    switch (this) {
      case TemplateType.weeklyLeft:
        return '左に時間軸、右にメモ欄';
      case TemplateType.weeklyVertical:
        return '縦軸に時間、横軸に曜日';
      case TemplateType.weeklyMemo:
        return '時間軸なし、自由記入';
      case TemplateType.weeklyBlock:
        return 'ブロック形式の週間';
      case TemplateType.weeklyGrid:
        return '方眼紙スタイル';
      case TemplateType.twoWeekSpread:
        return '2週間を見開きで表示';
      case TemplateType.monthlyBlock:
        return 'ブロック形式の月間';
      case TemplateType.monthlyHorizontal:
        return '横長の月間カレンダー';
      case TemplateType.twoMonthSpread:
        return '2か月を見開きで表示';
    }
  }
}
