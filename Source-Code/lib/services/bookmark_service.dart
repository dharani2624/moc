import 'package:shared_preferences/shared_preferences.dart';

/// Persists favorite municipal service IDs locally using [SharedPreferences].
class BookmarkService {
  static const _bookmarksKey = 'urbania_bookmarked_services';

  /// Returns all currently bookmarked service IDs.
  Future<Set<String>> getBookmarkedIds() async {
    final prefs = await SharedPreferences.getInstance();
    return (prefs.getStringList(_bookmarksKey) ?? []).toSet();
  }

  /// Checks whether [id] is currently saved in bookmarks.
  Future<bool> isBookmarked(String id) async {
    final ids = await getBookmarkedIds();
    return ids.contains(id);
  }

  /// Toggles [id] in bookmarks and returns `true` if added, `false` if removed.
  Future<bool> toggleBookmark(String id) async {
    final prefs = await SharedPreferences.getInstance();
    final ids = (prefs.getStringList(_bookmarksKey) ?? []).toSet();
    final added = ids.add(id);
    if (!added) {
      ids.remove(id);
    }
    await prefs.setStringList(_bookmarksKey, ids.toList());
    return added;
  }

  /// Removes [id] from saved bookmarks if present.
  Future<void> removeBookmark(String id) async {
    final prefs = await SharedPreferences.getInstance();
    final ids = (prefs.getStringList(_bookmarksKey) ?? []).toSet();
    ids.remove(id);
    await prefs.setStringList(_bookmarksKey, ids.toList());
  }

  /// Removes all saved bookmarks.
  Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_bookmarksKey);
  }
}
