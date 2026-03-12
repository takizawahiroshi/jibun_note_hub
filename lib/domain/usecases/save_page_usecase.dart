import '../models/page_document.dart';
import '../repositories/page_repository.dart';

/// ページを保存するユースケース
class SavePageUseCase {
  final PageRepository _repository;

  SavePageUseCase(this._repository);

  /// ページを保存
  Future<void> execute(PageDocument document) async {
    await _repository.savePage(document);
  }
}
