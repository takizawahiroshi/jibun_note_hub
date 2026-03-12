/// 図形の種類（30種）
enum ShapeType {
  // 基本図形
  rectangle,        // 長方形
  square,           // 正方形
  circle,           // 円
  ellipse,          // 楕円
  triangle,         // 三角形
  rightTriangle,    // 直角三角形
  diamond,          // ひし形
  pentagon,         // 五角形
  hexagon,          // 六角形
  
  // 矢印
  arrowRight,       // 右矢印
  arrowLeft,        // 左矢印
  arrowUp,          // 上矢印
  arrowDown,        // 下矢印
  arrowBidirectional, // 双方向矢印
  
  // 吹き出し
  speechBubbleRound,  // 丸吹き出し
  speechBubbleRect,   // 四角吹き出し
  thinkingBubble,     // 考える吹き出し
  
  // 装飾
  star,             // 星
  heart,            // ハート
  cloud,            // 雲
  
  // ビジネス図形
  parallelogram,    // 平行四辺形
  trapezoid,        // 台形
  cylinder,         // 円柱
  
  // チェック・記号
  checkmark,        // チェックマーク
  cross,            // ×印
  
  // ブラケット
  curlyBracket,     // 中括弧
  squareBracket,    // 角括弧
  
  // その他
  line,             // 直線
  dashedLine,       // 破線
  zigzagLine,       // ギザギザ線
}

extension ShapeTypeExtension on ShapeType {
  /// 表示名
  String get displayName {
    switch (this) {
      case ShapeType.rectangle: return '長方形';
      case ShapeType.square: return '正方形';
      case ShapeType.circle: return '円';
      case ShapeType.ellipse: return '楕円';
      case ShapeType.triangle: return '三角形';
      case ShapeType.rightTriangle: return '直角三角形';
      case ShapeType.diamond: return 'ひし形';
      case ShapeType.pentagon: return '五角形';
      case ShapeType.hexagon: return '六角形';
      case ShapeType.arrowRight: return '右矢印';
      case ShapeType.arrowLeft: return '左矢印';
      case ShapeType.arrowUp: return '上矢印';
      case ShapeType.arrowDown: return '下矢印';
      case ShapeType.arrowBidirectional: return '双方向矢印';
      case ShapeType.speechBubbleRound: return '丸吹き出し';
      case ShapeType.speechBubbleRect: return '四角吹き出し';
      case ShapeType.thinkingBubble: return '考える吹き出し';
      case ShapeType.star: return '星';
      case ShapeType.heart: return 'ハート';
      case ShapeType.cloud: return '雲';
      case ShapeType.parallelogram: return '平行四辺形';
      case ShapeType.trapezoid: return '台形';
      case ShapeType.cylinder: return '円柱';
      case ShapeType.checkmark: return 'チェックマーク';
      case ShapeType.cross: return '×印';
      case ShapeType.curlyBracket: return '中括弧';
      case ShapeType.squareBracket: return '角括弧';
      case ShapeType.line: return '直線';
      case ShapeType.dashedLine: return '破線';
      case ShapeType.zigzagLine: return 'ギザギザ線';
    }
  }
}
