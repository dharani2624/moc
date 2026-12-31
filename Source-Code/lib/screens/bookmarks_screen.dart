import 'package:material_ui/material_ui.dart';

import '../data/municipality_services_data.dart';
import '../services/bookmark_service.dart';
import '../theme/app_theme.dart';
import '../widgets/info_card.dart';
import 'service_detail_screen.dart';

class BookmarksScreen extends StatefulWidget {
  const BookmarksScreen({super.key});

  @override
  State<BookmarksScreen> createState() => _BookmarksScreenState();
}

class _BookmarksScreenState extends State<BookmarksScreen> {
  final _bookmarkService = BookmarkService();
  Set<String> _bookmarkedIds = {};
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final ids = await _bookmarkService.getBookmarkedIds();
    if (!mounted) return;
    setState(() {
      _bookmarkedIds = ids;
      _loading = false;
    });
  }

  Future<void> _remove(String id) async {
    await _bookmarkService.removeBookmark(id);
    await _load();
  }

  Future<void> _clearAll() async {
    await _bookmarkService.clearAll();
    await _load();
  }

  @override
  Widget build(BuildContext context) {
    final savedServices = municipalityServices
        .where((s) => _bookmarkedIds.contains(s.id))
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Saved Bookmarks'),
        actions: [
          if (savedServices.isNotEmpty)
            TextButton(
              onPressed: _clearAll,
              child: const Text('Clear all'),
            ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : savedServices.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.bookmark_border,
                          size: 48,
                          color: Theme.of(context).colorScheme.outline,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'No bookmarks yet',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Tap the bookmark icon on any service guide to save it here.',
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                )
              : ListView(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                  children: savedServices
                      .map(
                        (s) => Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: InfoCard(
                            icon: Icons.bookmark,
                            title: s.title,
                            subtitle:
                                '${s.department} • ${s.steps.length} steps',
                            accentColor: AppTheme.primaryNavy,
                            trailing: IconButton(
                              tooltip: 'Remove bookmark',
                              icon: const Icon(Icons.delete_outline),
                              onPressed: () => _remove(s.id),
                            ),
                            onTap: () async {
                              await Navigator.of(context).push<void>(
                                MaterialPageRoute<void>(
                                  builder: (_) => ServiceDetailScreen(
                                    service: s,
                                    icon: Icons.account_balance_outlined,
                                    accentColor: AppTheme.primaryNavy,
                                  ),
                                ),
                              );
                              _load();
                            },
                          ),
                        ),
                      )
                      .toList(),
                ),
    );
  }
}
