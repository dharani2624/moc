import 'package:shared_preferences/shared_preferences.dart';

class BookmarkService {
  static const _bookmarksKey = 'urbania_bookmarked_services';

  Future<Set<String>> getBookmarkedIds() async {
    final prefs = await SharedPreferences.getInstance();
    return (prefs.getStringList(_bookmarksKey) ?? []).toSet();
  }

  Future<bool> isBookmarked(String id) async {
    final ids = await getBookmarkedIds();
    return ids.contains(id);
  }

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

  Future<void> removeBookmark(String id) async {
    final prefs = await SharedPreferences.getInstance();
    final ids = (prefs.getStringList(_bookmarksKey) ?? []).toSet();
    ids.remove(id);
    await prefs.setStringList(_bookmarksKey, ids.toList());
  }
}
