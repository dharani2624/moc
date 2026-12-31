import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Unified local persistence layer for Urbania.
///
/// Centralizes CRUD operations (Create, Read, Update, Delete) backed by
/// [SharedPreferences] so user accounts, bookmarks, checklists, notifications,
/// feedback, and quiz results persist reliably across app restarts.
class LocalDatabase {
  LocalDatabase._();

  static final LocalDatabase instance = LocalDatabase._();

  Future<SharedPreferences> get _prefs => SharedPreferences.getInstance();

  // ---- Generic JSON List CRUD ----

  Future<List<Map<String, dynamic>>> getAll(String key) async {
    final prefs = await _prefs;
    final raw = prefs.getString(key);
    if (raw == null || raw.isEmpty) return [];
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded.cast<Map<String, dynamic>>();
  }

  Future<void> insert(
    String key,
    Map<String, dynamic> record, {
    bool prepend = false,
  }) async {
    final items = await getAll(key);
    if (prepend) {
      items.insert(0, record);
    } else {
      items.add(record);
    }
    final prefs = await _prefs;
    await prefs.setString(key, jsonEncode(items));
  }

  Future<bool> updateWhere(
    String key,
    bool Function(Map<String, dynamic> item) predicate,
    Map<String, dynamic> updatedRecord,
  ) async {
    final items = await getAll(key);
    final index = items.indexWhere(predicate);
    if (index == -1) return false;
    items[index] = updatedRecord;
    final prefs = await _prefs;
    await prefs.setString(key, jsonEncode(items));
    return true;
  }

  Future<bool> deleteWhere(
    String key,
    bool Function(Map<String, dynamic> item) predicate,
  ) async {
    final items = await getAll(key);
    final before = items.length;
    items.removeWhere(predicate);
    if (items.length == before) return false;
    final prefs = await _prefs;
    await prefs.setString(key, jsonEncode(items));
    return true;
  }

  // ---- String Set / List Helpers ----

  Future<Set<String>> getStringSet(String key) async {
    final prefs = await _prefs;
    return (prefs.getStringList(key) ?? []).toSet();
  }

  Future<void> saveStringSet(String key, Set<String> values) async {
    final prefs = await _prefs;
    await prefs.setStringList(key, values.toList());
  }

  // ---- Key-Value Helpers ----

  Future<String?> getString(String key) async {
    final prefs = await _prefs;
    return prefs.getString(key);
  }

  Future<void> setString(String key, String value) async {
    final prefs = await _prefs;
    await prefs.setString(key, value);
  }

  Future<void> remove(String key) async {
    final prefs = await _prefs;
    await prefs.remove(key);
  }
}
