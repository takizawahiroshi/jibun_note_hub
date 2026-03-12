import 'package:flutter_test/flutter_test.dart';
import 'package:jibun_note/domain/models/date_key.dart';

void main() {
  group('DateKey', () {
    test('should create DateKey from DateTime', () {
      final date = DateTime(2026, 1, 22);
      final dateKey = DateKey.fromDateTime(date);
      
      expect(dateKey.value, '2026-01-22');
    });

    test('should convert DateKey to DateTime', () {
      final dateKey = DateKey(value: '2026-01-22');
      final dateTime = dateKey.toDateTime();
      
      expect(dateTime.year, 2026);
      expect(dateTime.month, 1);
      expect(dateTime.day, 22);
    });

    test('should get week start (Monday)', () {
      // 2026-01-22は木曜日
      final thursday = DateKey(value: '2026-01-22');
      final monday = thursday.weekStart;
      
      // その週の月曜日は2026-01-19
      expect(monday.value, '2026-01-19');
    });

    test('should get week end (Sunday)', () {
      final thursday = DateKey(value: '2026-01-22');
      final sunday = thursday.weekEnd;
      
      // その週の日曜日は2026-01-25
      expect(sunday.value, '2026-01-25');
    });

    test('should add days correctly', () {
      final date = DateKey(value: '2026-01-22');
      final nextDay = date.addDays(1);
      
      expect(nextDay.value, '2026-01-23');
    });

    test('should add weeks correctly', () {
      final date = DateKey(value: '2026-01-22');
      final nextWeek = date.addWeeks(1);
      
      expect(nextWeek.value, '2026-01-29');
    });

    test('should format display string correctly', () {
      final date = DateKey(value: '2026-01-22');
      final displayString = date.toDisplayString();
      
      expect(displayString, '2026/01/22');
    });

    test('should get weekday correctly', () {
      // 2026-01-19は月曜日（weekday = 1）
      final monday = DateKey(value: '2026-01-19');
      expect(monday.weekday, 1);
      
      // 2026-01-25は日曜日（weekday = 7）
      final sunday = DateKey(value: '2026-01-25');
      expect(sunday.weekday, 7);
    });
  });
}
