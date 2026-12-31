import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static const String _checklistKey = 'buywise_safety_checklist';
  static const String _purchasesKey = 'buywise_purchases';
  static const String _evidenceKey = 'buywise_evidence';
  static const String _issuesKey = 'buywise_issues';
  static const String _completedLessonsKey = 'buywise_completed_lessons';
  static const String _quizBestScoreKey = 'buywise_quiz_best_score';
  static const String _complaintDraftsKey = 'buywise_complaint_drafts';

  Future<Set<String>> loadCheckedSafetyIds() async {
    final prefs = await SharedPreferences.getInstance();
    return (prefs.getStringList(_checklistKey) ?? const <String>[]).toSet();
  }

  Future<void> saveCheckedSafetyIds(Set<String> ids) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_checklistKey, ids.toList());
  }

  Future<List<Map<String, dynamic>>> loadJsonList(String key) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(key);
    if (raw == null || raw.isEmpty) return <Map<String, dynamic>>[];
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded.map((e) => Map<String, dynamic>.from(e as Map)).toList();
  }

  Future<void> saveJsonList(String key, List<Map<String, dynamic>> items) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(key, jsonEncode(items));
  }

  Future<List<Map<String, dynamic>>> loadPurchases() => loadJsonList(_purchasesKey);
  Future<void> savePurchases(List<Map<String, dynamic>> items) => saveJsonList(_purchasesKey, items);

  Future<List<Map<String, dynamic>>> loadEvidence() => loadJsonList(_evidenceKey);
  Future<void> saveEvidence(List<Map<String, dynamic>> items) => saveJsonList(_evidenceKey, items);

  Future<List<Map<String, dynamic>>> loadIssues() => loadJsonList(_issuesKey);
  Future<void> saveIssues(List<Map<String, dynamic>> items) => saveJsonList(_issuesKey, items);

  Future<List<Map<String, dynamic>>> loadComplaintDrafts() => loadJsonList(_complaintDraftsKey);
  Future<void> saveComplaintDrafts(List<Map<String, dynamic>> items) =>
      saveJsonList(_complaintDraftsKey, items);

  Future<Set<String>> loadCompletedLessons() async {
    final prefs = await SharedPreferences.getInstance();
    return (prefs.getStringList(_completedLessonsKey) ?? const <String>[]).toSet();
  }

  Future<void> saveCompletedLessons(Set<String> ids) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_completedLessonsKey, ids.toList());
  }

  Future<int> loadQuizBestScore() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_quizBestScoreKey) ?? 0;
  }

  Future<void> saveQuizBestScore(int score) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_quizBestScoreKey, score);
  }

  Future<void> clearAllLocalData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_checklistKey);
    await prefs.remove(_purchasesKey);
    await prefs.remove(_evidenceKey);
    await prefs.remove(_issuesKey);
    await prefs.remove(_completedLessonsKey);
    await prefs.remove(_quizBestScoreKey);
    await prefs.remove(_complaintDraftsKey);
  }
}
