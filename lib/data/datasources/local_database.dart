import 'package:hive_flutter/hive_flutter.dart';
import 'dart:convert';

/// ローカルデータベース - Hiveを使用
class LocalDatabase {
  static const String _pagesBoxName = 'pages';
  Box<String>? _pagesBox;

  /// データベースを初期化
  Future<void> initialize() async {
    await Hive.initFlutter();
    _pagesBox = await Hive.openBox<String>(_pagesBoxName);
  }

  /// ページデータを保存
  Future<void> savePage(String key, Map<String, dynamic> data) async {
    if (_pagesBox == null) {
      throw Exception('Database not initialized');
    }
    await _pagesBox!.put(key, jsonEncode(data));
  }

  /// ページデータを取得
  Future<Map<String, dynamic>?> getPage(String key) async {
    if (_pagesBox == null) {
      throw Exception('Database not initialized');
    }
    final jsonString = _pagesBox!.get(key);
    if (jsonString == null) return null;
    return jsonDecode(jsonString) as Map<String, dynamic>;
  }

  /// すべてのページキーを取得
  Future<List<String>> getAllKeys() async {
    if (_pagesBox == null) {
      throw Exception('Database not initialized');
    }
    return _pagesBox!.keys.cast<String>().toList();
  }

  /// ページを削除
  Future<void> deletePage(String key) async {
    if (_pagesBox == null) {
      throw Exception('Database not initialized');
    }
    await _pagesBox!.delete(key);
  }

  /// すべてのデータをクリア（デバッグ用）
  Future<void> clear() async {
    if (_pagesBox == null) {
      throw Exception('Database not initialized');
    }
    await _pagesBox!.clear();
  }
}
