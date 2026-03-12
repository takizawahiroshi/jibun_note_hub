import 'package:freezed_annotation/freezed_annotation.dart';
import 'canvas_element.dart';
import 'date_key.dart';

part 'page_document.freezed.dart';
part 'page_document.g.dart';

/// ページドキュメント - ページのすべての要素を含む
@freezed
class PageDocument with _$PageDocument {
  const factory PageDocument({
    required DateKey weekStartDate, // 週の開始日（月曜日）
    required List<CanvasElement> elements,
    required DateTime lastModified,
  }) = _PageDocument;

  const PageDocument._();

  factory PageDocument.fromJson(Map<String, dynamic> json) => 
      _$PageDocumentFromJson(json);

  /// 空のドキュメントを作成
  factory PageDocument.empty(DateKey weekStartDate) {
    return PageDocument(
      weekStartDate: weekStartDate,
      elements: [],
      lastModified: DateTime.now(),
    );
  }

  /// 要素を追加した新しいドキュメントを作成
  PageDocument addElement(CanvasElement element) {
    return copyWith(
      elements: [...elements, element],
      lastModified: DateTime.now(),
    );
  }

  /// 要素を削除した新しいドキュメントを作成
  PageDocument removeElement(String elementId) {
    return copyWith(
      elements: elements.where((e) => e.id != elementId).toList(),
      lastModified: DateTime.now(),
    );
  }

  /// 要素を更新した新しいドキュメントを作成
  PageDocument updateElement(String elementId, CanvasElement newElement) {
    return copyWith(
      elements: elements.map((e) => e.id == elementId ? newElement : e).toList(),
      lastModified: DateTime.now(),
    );
  }

  /// 特定の日付の要素のみをフィルタ
  List<CanvasElement> getElementsForDate(DateKey date) {
    // 将来的に要素に日付情報を持たせる場合の準備
    // 現在は全要素を返す
    return elements;
  }
}

/// Undo/Redoのための履歴管理
class UndoRedoStack {
  final List<PageDocument> _undoStack = [];
  final List<PageDocument> _redoStack = [];
  static const int maxStackSize = 50;

  /// 現在の状態を保存
  void push(PageDocument document) {
    _undoStack.add(document);
    _redoStack.clear();
    
    // スタックサイズを制限
    if (_undoStack.length > maxStackSize) {
      _undoStack.removeAt(0);
    }
  }

  /// Undoが可能か
  bool get canUndo => _undoStack.isNotEmpty;

  /// Redoが可能か
  bool get canRedo => _redoStack.isNotEmpty;

  /// Undo実行
  PageDocument? undo(PageDocument current) {
    if (!canUndo) return null;
    
    _redoStack.add(current);
    final previous = _undoStack.removeLast();
    return previous;
  }

  /// Redo実行
  PageDocument? redo(PageDocument current) {
    if (!canRedo) return null;
    
    _undoStack.add(current);
    final next = _redoStack.removeLast();
    return next;
  }

  /// スタックをクリア
  void clear() {
    _undoStack.clear();
    _redoStack.clear();
  }
}
