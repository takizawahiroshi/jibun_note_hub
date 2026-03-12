import '../models/page_document.dart';

/// Undoを実行するユースケース
class UndoUseCase {
  PageDocument? execute({
    required PageDocument current,
    required UndoRedoStack stack,
  }) {
    return stack.undo(current);
  }
}

/// Redoを実行するユースケース
class RedoUseCase {
  PageDocument? execute({
    required PageDocument current,
    required UndoRedoStack stack,
  }) {
    return stack.redo(current);
  }
}
