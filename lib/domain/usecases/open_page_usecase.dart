import '../models/date_key.dart';
import '../models/page_document.dart';
import '../repositories/page_repository.dart';

/// ページを開くユースケース
class OpenPageUseCase {
  final PageRepository _repository;

  OpenPageUseCase(this._repository);

  /// 指定した週のページを開く
  Future<PageDocument> execute(DateKey date) async {
    final weekStartDate = date.weekStart;
    return await _repository.getPage(weekStartDate);
  }

  /// 今日のページを開く
  Future<PageDocument> executeToday() async {
    return await execute(DateKey.today());
  }
}
