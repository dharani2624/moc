import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:urbania/services/local_database.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('LocalDatabase supports insert, read, update, and delete', () async {
    final db = LocalDatabase.instance;
    const key = 'test_records';

    await db.insert(key, {'id': '1', 'name': 'Birth Certificate'});
    var items = await db.getAll(key);
    expect(items.length, 1);
    expect(items.first['name'], 'Birth Certificate');

    final updated = await db.updateWhere(
      key,
      (item) => item['id'] == '1',
      {'id': '1', 'name': 'Birth Certificate Guide'},
    );
    expect(updated, isTrue);
    items = await db.getAll(key);
    expect(items.first['name'], 'Birth Certificate Guide');

    final deleted = await db.deleteWhere(key, (item) => item['id'] == '1');
    expect(deleted, isTrue);
    expect(await db.getAll(key), isEmpty);
  });
}
