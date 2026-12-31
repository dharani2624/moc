import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:urbania/services/bookmark_service.dart';

void main() {
  late BookmarkService service;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    service = BookmarkService();
  });

  test('toggleBookmark adds and removes service IDs', () async {
    final added = await service.toggleBookmark('birth-certificate');
    expect(added, isTrue);
    expect(await service.isBookmarked('birth-certificate'), isTrue);

    final removed = await service.toggleBookmark('birth-certificate');
    expect(removed, isFalse);
    expect(await service.isBookmarked('birth-certificate'), isFalse);
  });

  test('clearAll removes every saved bookmark', () async {
    await service.toggleBookmark('property-tax');
    await service.toggleBookmark('water-supply');
    expect((await service.getBookmarkedIds()).length, 2);

    await service.clearAll();
    expect(await service.getBookmarkedIds(), isEmpty);
  });
}
