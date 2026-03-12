import '../models/date_key.dart';
import '../models/page_document.dart';

/// ページデータの永続化インターフェース
/// Data層で実装される
abstract class PageRepository {
  /// ページを取得（存在しない場合は空のドキュメントを返す）
  Future<PageDocument> getPage(DateKey weekStartDate);

  /// ページを保存
  Future<void> savePage(PageDocument document);

  /// すべてのページを取得（デバッグ・エクスポート用）
  Future<List<PageDocument>> getAllPages();

  /// ページを削除
  Future<void> deletePage(DateKey weekStartDate);

  /// ローカルストレージを初期化
  Future<void> initialize();
}
