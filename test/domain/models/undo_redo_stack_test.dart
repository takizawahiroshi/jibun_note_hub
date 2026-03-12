import 'package:flutter_test/flutter_test.dart';
import 'package:jibun_note/domain/models/page_document.dart';
import 'package:jibun_note/domain/models/date_key.dart';

void main() {
  group('UndoRedoStack', () {
    late UndoRedoStack stack;
    late PageDocument doc1;
    late PageDocument doc2;
    late PageDocument doc3;

    setUp(() {
      stack = UndoRedoStack();
      final weekStart = DateKey(value: '2026-01-19');
      doc1 = PageDocument.empty(weekStart);
      doc2 = PageDocument(
        weekStartDate: weekStart,
        elements: [],
        lastModified: DateTime.now(),
      );
      doc3 = PageDocument(
        weekStartDate: weekStart,
        elements: [],
        lastModified: DateTime.now().add(Duration(seconds: 1)),
      );
    });

    test('should start with empty stacks', () {
      expect(stack.canUndo, false);
      expect(stack.canRedo, false);
    });

    test('should push document to undo stack', () {
      stack.push(doc1);
      
      expect(stack.canUndo, true);
      expect(stack.canRedo, false);
    });

    test('should undo to previous state', () {
      stack.push(doc1);
      final undone = stack.undo(doc2);
      
      expect(undone, doc1);
      expect(stack.canUndo, false);
      expect(stack.canRedo, true);
    });

    test('should redo to next state', () {
      stack.push(doc1);
      stack.undo(doc2);
      final redone = stack.redo(doc1);
      
      expect(redone, doc2);
      expect(stack.canUndo, true);
      expect(stack.canRedo, false);
    });

    test('should clear redo stack when new action is pushed', () {
      stack.push(doc1);
      stack.undo(doc2);
      
      expect(stack.canRedo, true);
      
      stack.push(doc3);
      
      expect(stack.canRedo, false);
    });

    test('should limit stack size to 50', () {
      // 51個の状態をプッシュ
      for (int i = 0; i < 51; i++) {
        stack.push(PageDocument(
          weekStartDate: DateKey(value: '2026-01-19'),
          elements: [],
          lastModified: DateTime.now().add(Duration(seconds: i)),
        ));
      }
      
      // 最初の状態は削除されているはず
      int undoCount = 0;
      while (stack.canUndo) {
        stack.undo(doc1);
        undoCount++;
      }
      
      expect(undoCount, 50);
    });

    test('should return null when undo on empty stack', () {
      final result = stack.undo(doc1);
      
      expect(result, null);
    });

    test('should return null when redo on empty stack', () {
      final result = stack.redo(doc1);
      
      expect(result, null);
    });

    test('should clear all stacks', () {
      stack.push(doc1);
      stack.push(doc2);
      stack.undo(doc3);
      
      expect(stack.canUndo, true);
      expect(stack.canRedo, true);
      
      stack.clear();
      
      expect(stack.canUndo, false);
      expect(stack.canRedo, false);
    });

    test('should handle multiple undo/redo operations', () {
      // 3つの状態をプッシュ
      stack.push(doc1);
      stack.push(doc2);
      stack.push(doc3);
      
      // 2回Undo
      final undo1 = stack.undo(PageDocument.empty(DateKey(value: '2026-01-19')));
      final undo2 = stack.undo(undo1!);
      
      expect(undo2, doc1);
      expect(stack.canUndo, false);
      expect(stack.canRedo, true);
      
      // 1回Redo
      final redo1 = stack.redo(undo2!);
      
      expect(redo1, undo1);
      expect(stack.canUndo, true);
      expect(stack.canRedo, true);
    });
  });
}
