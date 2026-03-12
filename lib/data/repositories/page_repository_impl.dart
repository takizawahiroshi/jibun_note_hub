import '../../domain/models/date_key.dart';
import '../../domain/models/page_document.dart';
import '../../domain/repositories/page_repository.dart';
import '../datasources/local_database.dart';

/// PageRepositoryの実装
class PageRepositoryImpl implements PageRepository {
  final LocalDatabase _database;

  PageRepositoryImpl(this._database);

  @override
  Future<void> initialize() async {
    await _database.initialize();
  }

  @override
  Future<PageDocument> getPage(DateKey weekStartDate) async {
    final key = _makeKey(weekStartDate);
    final data = await _database.getPage(key);
    
    if (data == null) {
      return PageDocument.empty(weekStartDate);
    }
    
    try {
      return PageDocument.fromJson(data);
    } catch (e) {
      // パースエラーの場合は空のドキュメントを返す
      return PageDocument.empty(weekStartDate);
    }
  }

  @override
  Future<void> savePage(PageDocument document) async {
    final key = _makeKey(document.weekStartDate);
    final data = document.toJson();
    await _database.savePage(key, data);
  }

  @override
  Future<List<PageDocument>> getAllPages() async {
    final keys = await _database.getAllKeys();
    final pages = <PageDocument>[];
    
    for (final key in keys) {
      final data = await _database.getPage(key);
      if (data != null) {
        try {
          pages.add(PageDocument.fromJson(data));
        } catch (e) {
          // パースエラーは無視
        }
      }
    }
    
    return pages;
  }

  @override
  Future<void> deletePage(DateKey weekStartDate) async {
    final key = _makeKey(weekStartDate);
    await _database.deletePage(key);
  }

  /// ページキーを生成（週の開始日をキーとする）
  String _makeKey(DateKey weekStartDate) {
    return 'page_${weekStartDate.value}';
  }
}
