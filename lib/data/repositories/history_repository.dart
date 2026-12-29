import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/storage_keys.dart';
import '../models/quiz_attempt.dart';

/// Persists finished attempts as a JSON list in shared_preferences.
class HistoryRepository {
  HistoryRepository(this._prefs);
  final SharedPreferences _prefs;

  /// Newest first.
  List<QuizAttempt> load() {
    final raw = _prefs.getString(StorageKeys.history);
    if (raw == null) return [];
    try {
      final list = (jsonDecode(raw) as List)
          .map((e) => QuizAttempt.fromJson(e as Map<String, dynamic>))
          .toList();
      list.sort((a, b) => b.date.compareTo(a.date));
      return list;
    } catch (_) {
      return []; // corrupt data should never crash the app
    }
  }

  Future<void> _save(List<QuizAttempt> items) => _prefs.setString(
      StorageKeys.history, jsonEncode(items.map((a) => a.toJson()).toList()));

  Future<List<QuizAttempt>> add(QuizAttempt attempt) async {
    final items = [attempt, ...load()];
    await _save(items);
    return items;
  }

  Future<List<QuizAttempt>> delete(String id) async {
    final items = load()..removeWhere((a) => a.id == id);
    await _save(items);
    return items;
  }

  Future<void> clear() => _prefs.remove(StorageKeys.history);
}
