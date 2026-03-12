import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import '../../domain/models/date_key.dart';
import '../../domain/models/page_document.dart';
import '../../domain/usecases/open_page_usecase.dart';
import '../../domain/usecases/add_stroke_usecase.dart';
import '../../domain/usecases/undo_redo_usecase.dart';
import '../../domain/usecases/save_page_usecase.dart';
import '../../core/di/providers.dart';

/// ページの状態
class PageState {
  final DateKey currentWeekStart;
  final PageDocument document;
  final UndoRedoStack undoRedoStack;
  final bool isSaving;
  final String? errorMessage;

  PageState({
    required this.currentWeekStart,
    required this.document,
    required this.undoRedoStack,
    this.isSaving = false,
    this.errorMessage,
  });

  PageState copyWith({
    DateKey? currentWeekStart,
    PageDocument? document,
    UndoRedoStack? undoRedoStack,
    bool? isSaving,
    String? errorMessage,
  }) {
    return PageState(
      currentWeekStart: currentWeekStart ?? this.currentWeekStart,
      document: document ?? this.document,
      undoRedoStack: undoRedoStack ?? this.undoRedoStack,
      isSaving: isSaving ?? this.isSaving,
      errorMessage: errorMessage,
    );
  }
}

/// ページ状態を管理するStateNotifier
class PageNotifier extends StateNotifier<PageState> {
  final OpenPageUseCase _openPageUseCase;
  final AddStrokeUseCase _addStrokeUseCase;
  final UndoUseCase _undoUseCase;
  final RedoUseCase _redoUseCase;
  final SavePageUseCase _savePageUseCase;

  PageNotifier({
    required OpenPageUseCase openPageUseCase,
    required AddStrokeUseCase addStrokeUseCase,
    required UndoUseCase undoUseCase,
    required RedoUseCase redoUseCase,
    required SavePageUseCase savePageUseCase,
  })  : _openPageUseCase = openPageUseCase,
        _addStrokeUseCase = addStrokeUseCase,
        _undoUseCase = undoUseCase,
        _redoUseCase = redoUseCase,
        _savePageUseCase = savePageUseCase,
        super(PageState(
          currentWeekStart: DateKey.today().weekStart,
          document: PageDocument.empty(DateKey.today().weekStart),
          undoRedoStack: UndoRedoStack(),
        ));

  /// 初期化 - 今日のページを開く
  Future<void> initialize() async {
    try {
      final document = await _openPageUseCase.executeToday();
      state = state.copyWith(document: document);
    } catch (e) {
      state = state.copyWith(errorMessage: 'ページの読み込みに失敗しました');
    }
  }

  /// 指定した週のページを開く
  Future<void> openWeek(DateKey date) async {
    try {
      // 現在のページを保存
      await _autoSave();

      final weekStart = date.weekStart;
      final document = await _openPageUseCase.execute(date);
      
      state = PageState(
        currentWeekStart: weekStart,
        document: document,
        undoRedoStack: UndoRedoStack(),
      );
    } catch (e) {
      state = state.copyWith(errorMessage: 'ページの読み込みに失敗しました');
    }
  }

  /// 前の週へ移動
  Future<void> previousWeek() async {
    final previousWeekStart = state.currentWeekStart.addWeeks(-1);
    await openWeek(previousWeekStart);
  }

  /// 次の週へ移動
  Future<void> nextWeek() async {
    final nextWeekStart = state.currentWeekStart.addWeeks(1);
    await openWeek(nextWeekStart);
  }

  /// ストロークを追加
  void addStroke({
    required List<Offset> points,
    required Color color,
    required double width,
    required bool isHighlighter,
  }) {
    // 現在の状態をUndoスタックに保存
    state.undoRedoStack.push(state.document);

    final newDocument = _addStrokeUseCase.execute(
      currentDocument: state.document,
      points: points,
      color: color,
      width: width,
      isHighlighter: isHighlighter,
    );

    state = state.copyWith(document: newDocument);
    _autoSave();
  }

  /// Undo実行
  void undo() {
    final previousDocument = _undoUseCase.execute(
      current: state.document,
      stack: state.undoRedoStack,
    );

    if (previousDocument != null) {
      state = state.copyWith(document: previousDocument);
      _autoSave();
    }
  }

  /// Redo実行
  void redo() {
    final nextDocument = _redoUseCase.execute(
      current: state.document,
      stack: state.undoRedoStack,
    );

    if (nextDocument != null) {
      state = state.copyWith(document: nextDocument);
      _autoSave();
    }
  }

  /// 自動保存
  Future<void> _autoSave() async {
    try {
      await _savePageUseCase.execute(state.document);
    } catch (e) {
      // 自動保存の失敗は静かに処理
      debugPrint('Auto-save failed: $e');
    }
  }

  /// Undo可能か
  bool get canUndo => state.undoRedoStack.canUndo;

  /// Redo可能か
  bool get canRedo => state.undoRedoStack.canRedo;
}

/// PageNotifier Provider
final pageNotifierProvider = StateNotifierProvider<PageNotifier, PageState>((ref) {
  return PageNotifier(
    openPageUseCase: ref.watch(openPageUseCaseProvider),
    addStrokeUseCase: ref.watch(addStrokeUseCaseProvider),
    undoUseCase: ref.watch(undoUseCaseProvider),
    redoUseCase: ref.watch(redoUseCaseProvider),
    savePageUseCase: ref.watch(savePageUseCaseProvider),
  );
});
