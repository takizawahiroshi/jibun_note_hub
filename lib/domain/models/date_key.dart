import 'package:freezed_annotation/freezed_annotation.dart';

part 'date_key.freezed.dart';
part 'date_key.g.dart';

/// 日付を一意に識別するValue Object (YYYY-MM-DD形式)
@freezed
class DateKey with _$DateKey {
  const factory DateKey({
    required String value, // YYYY-MM-DD
  }) = _DateKey;

  const DateKey._();

  factory DateKey.fromJson(Map<String, dynamic> json) => _$DateKeyFromJson(json);

  /// 今日の日付キーを生成
  factory DateKey.today() {
    final now = DateTime.now();
    return DateKey(value: _formatDate(now));
  }

  /// DateTimeから生成
  factory DateKey.fromDateTime(DateTime date) {
    return DateKey(value: _formatDate(date));
  }

  /// DateTimeに変換
  DateTime toDateTime() {
    return DateTime.parse(value);
  }

  /// その週の月曜日の日付キーを取得（週間ビューの開始日）
  DateKey get weekStart {
    final date = toDateTime();
    final weekday = date.weekday; // 月曜=1, 日曜=7
    final monday = date.subtract(Duration(days: weekday - 1));
    return DateKey.fromDateTime(monday);
  }

  /// その週の日曜日の日付キーを取得（週間ビューの終了日）
  DateKey get weekEnd {
    return weekStart.addDays(6);
  }

  /// 日数を加算
  DateKey addDays(int days) {
    final date = toDateTime().add(Duration(days: days));
    return DateKey.fromDateTime(date);
  }

  /// 週数を加算
  DateKey addWeeks(int weeks) {
    return addDays(weeks * 7);
  }

  /// 日付フォーマット（YYYY-MM-DD）
  static String _formatDate(DateTime date) {
    return '${date.year.toString().padLeft(4, '0')}-'
        '${date.month.toString().padLeft(2, '0')}-'
        '${date.day.toString().padLeft(2, '0')}';
  }

  /// 表示用フォーマット（例: 2026/01/22）
  String toDisplayString() {
    final date = toDateTime();
    return '${date.year}/${date.month.toString().padLeft(2, '0')}/${date.day.toString().padLeft(2, '0')}';
  }

  /// 曜日を取得（月曜=1, 日曜=7）
  int get weekday => toDateTime().weekday;
}
