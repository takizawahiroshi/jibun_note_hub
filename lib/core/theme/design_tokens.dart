import 'package:flutter/material.dart';

/// Design Tokens - 全UIの唯一の真実
/// コンポーネント内でこれらの値を直接参照し、ハードコードしないこと
class DesignTokens {
  DesignTokens._();

  // ========== カラー ==========
  
  /// アプリ背景
  static const Color background = Color(0xFFF7F8FA);
  
  /// カード/パネル
  static const Color surface = Color(0xFFFFFFFF);
  
  /// サブ背景、ツールバー背景
  static const Color surfaceSubtle = Color(0xFFF1F3F6);
  
  /// 境界線
  static const Color border = Color(0xFFE2E6ED);
  
  /// 主要テキスト
  static const Color textPrimary = Color(0xFF0F172A);
  
  /// 二次テキスト
  static const Color textSecondary = Color(0xFF475569);
  
  /// 三次テキスト
  static const Color textTertiary = Color(0xFF94A3B8);
  
  /// 主要アクション
  static const Color accent = Color(0xFF2563EB);
  
  /// アクセントサブトル
  static const Color accentSubtle = Color(0xFFDBEAFE);
  
  /// 危険アクション
  static const Color danger = Color(0xFFDC2626);
  
  /// インク - 黒
  static const Color inkBlack = Color(0xFF111827);
  
  /// インク - 赤
  static const Color inkRed = Color(0xFFDC2626);
  
  /// インク - 青
  static const Color inkBlue = Color(0xFF2563EB);
  
  /// 蛍光 - 黄（半透明で使用）
  static const Color highlighterYellow = Color(0xFFFDE047);
  
  /// 蛍光 - ピンク（半透明で使用）
  static const Color highlighterPink = Color(0xFFFDA4AF);

  // ========== タイポグラフィ ==========
  
  static const String fontFamily = 'NotoSansJP';
  
  /// タイトル Large - 20sp / SemiBold / 1.3
  static const TextStyle titleL = TextStyle(
    fontFamily: fontFamily,
    fontSize: 20,
    fontWeight: FontWeight.w600,
    height: 1.3,
    color: textPrimary,
  );
  
  /// タイトル Medium - 17sp / SemiBold / 1.35
  static const TextStyle titleM = TextStyle(
    fontFamily: fontFamily,
    fontSize: 17,
    fontWeight: FontWeight.w600,
    height: 1.35,
    color: textPrimary,
  );
  
  /// ボディ - 15sp / Regular / 1.55
  static const TextStyle body = TextStyle(
    fontFamily: fontFamily,
    fontSize: 15,
    fontWeight: FontWeight.w400,
    height: 1.55,
    color: textPrimary,
  );
  
  /// キャプション - 12sp / Regular / 1.4
  static const TextStyle caption = TextStyle(
    fontFamily: fontFamily,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 1.4,
    color: textSecondary,
  );
  
  /// モノスペース Small - 12sp / Regular
  static const TextStyle monoSmall = TextStyle(
    fontFamily: fontFamily,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 1.4,
    color: textSecondary,
  );

  // ========== 余白（Spacing Scale）==========
  
  static const double spacingXs = 4.0;
  static const double spacingS = 8.0;
  static const double spacingM = 12.0;
  static const double spacingL = 16.0;
  static const double spacingXl = 24.0;
  static const double spacingXxl = 32.0;

  // ========== 角丸（Radius Scale）==========
  
  static const double radiusS = 8.0;
  static const double radiusM = 12.0;
  static const double radiusL = 16.0;
  
  static const BorderRadius borderRadiusS = BorderRadius.all(Radius.circular(radiusS));
  static const BorderRadius borderRadiusM = BorderRadius.all(Radius.circular(radiusM));
  static const BorderRadius borderRadiusL = BorderRadius.all(Radius.circular(radiusL));

  // ========== シャドウ（Shadow Scale）==========
  
  /// Shadow1: 0 1 2 / 8%
  static final List<BoxShadow> shadow1 = [
    BoxShadow(
      color: Colors.black.withOpacity(0.08),
      offset: const Offset(0, 1),
      blurRadius: 2,
    ),
  ];
  
  /// Shadow2: 0 8 24 / 10%
  static final List<BoxShadow> shadow2 = [
    BoxShadow(
      color: Colors.black.withOpacity(0.10),
      offset: const Offset(0, 8),
      blurRadius: 24,
    ),
  ];

  // ========== コンポーネント高さ ==========
  
  static const double topBarHeight = 52.0;
  static const double toolBarHeight = 56.0;
  static const double controlHeight = 40.0;
  static const double iconSize = 20.0;

  // ========== ペン設定 ==========
  
  /// ペン太さ - 細い
  static const double penThin = 1.5;
  
  /// ペン太さ - ふつう
  static const double penNormal = 3.0;
  
  /// ペン太さ - 太い
  static const double penThick = 5.0;
  
  /// 蛍光ペン太さ
  static const double highlighterWidth = 12.0;
  
  /// 蛍光ペン透明度
  static const double highlighterOpacity = 0.4;
}
