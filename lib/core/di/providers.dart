import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/local_database.dart';
import '../../data/repositories/page_repository_impl.dart';
import '../../domain/repositories/page_repository.dart';
import '../../domain/usecases/open_page_usecase.dart';
import '../../domain/usecases/add_stroke_usecase.dart';
import '../../domain/usecases/undo_redo_usecase.dart';
import '../../domain/usecases/save_page_usecase.dart';

/// LocalDatabase Provider
final localDatabaseProvider = Provider<LocalDatabase>((ref) {
  return LocalDatabase();
});

/// PageRepository Provider
final pageRepositoryProvider = Provider<PageRepository>((ref) {
  final database = ref.watch(localDatabaseProvider);
  return PageRepositoryImpl(database);
});

/// OpenPageUseCase Provider
final openPageUseCaseProvider = Provider<OpenPageUseCase>((ref) {
  final repository = ref.watch(pageRepositoryProvider);
  return OpenPageUseCase(repository);
});

/// AddStrokeUseCase Provider
final addStrokeUseCaseProvider = Provider<AddStrokeUseCase>((ref) {
  return AddStrokeUseCase();
});

/// UndoUseCase Provider
final undoUseCaseProvider = Provider<UndoUseCase>((ref) {
  return UndoUseCase();
});

/// RedoUseCase Provider
final redoUseCaseProvider = Provider<RedoUseCase>((ref) {
  return RedoUseCase();
});

/// SavePageUseCase Provider
final savePageUseCaseProvider = Provider<SavePageUseCase>((ref) {
  final repository = ref.watch(pageRepositoryProvider);
  return SavePageUseCase(repository);
});
