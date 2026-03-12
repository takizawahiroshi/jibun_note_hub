/// シールの種類（20種）
enum StickerType {
  // 評価
  circle,           // ◯
  cross,            // ×
  triangle,         // △
  doubleCir

cle,      // ◎
  flowerCircle,     // 💮（花丸）
  
  // スタンプ
  thumbsUp,         // 👍
  thumbsDown,       // 👎
  clapping,         // 👏
  fire,             // 🔥
  star,             // ⭐
  
  // 感情
  smileHappy,       // 😊
  smileSad,         // 😢
  smileAngry,       // 😠
  smileThinking,    // 🤔
  
  // ビジネス
  important,        // ‼️ 重要
  checkmark,        // ✓ チェック
  warning,          // ⚠️ 警告
  question,         // ❓ 質問
  
  // その他
  lightBulb,        // 💡 アイデア
  memo,             // 📝 メモ
}

extension StickerTypeExtension on StickerType {
  /// 表示名
  String get displayName {
    switch (this) {
      case StickerType.circle: return '◯';
      case StickerType.cross: return '×';
      case StickerType.triangle: return '△';
      case StickerType.doubleCircle: return '◎';
      case StickerType.flowerCircle: return '💮';
      case StickerType.thumbsUp: return '👍';
      case StickerType.thumbsDown: return '👎';
      case StickerType.clapping: return '👏';
      case StickerType.fire: return '🔥';
      case StickerType.star: return '⭐';
      case StickerType.smileHappy: return '😊';
      case StickerType.smileSad: return '😢';
      case StickerType.smileAngry: return '😠';
      case StickerType.smileThinking: return '🤔';
      case StickerType.important: return '‼️';
      case StickerType.checkmark: return '✓';
      case StickerType.warning: return '⚠️';
      case StickerType.question: return '❓';
      case StickerType.lightBulb: return '💡';
      case StickerType.memo: return '📝';
    }
  }
}
