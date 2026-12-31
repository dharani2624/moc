import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../theme/app_theme.dart';

class _NotificationItem {
  const _NotificationItem({
    required this.id,
    required this.title,
    required this.message,
    required this.category,
    required this.dateLabel,
  });

  final String id;
  final String title;
  final String message;
  final String category;
  final String dateLabel;
}

const List<_NotificationItem> _notifications = [
  _NotificationItem(
    id: 'tax-rebate-2026',
    title: 'Property Tax Early Rebate Window',
    message:
        'Verify your assessment number on your local municipal portal to check eligibility for early-payment rebates before the deadline.',
    category: 'Announcement',
    dateLabel: 'Today',
  ),
  _NotificationItem(
    id: 'saturday-desk',
    title: 'Extended Saturday Help Desk',
    message:
        'Citizen counters are open Saturdays 9:30 AM – 2:00 PM for Birth, Death, and Trade License inquiries.',
    category: 'Service Update',
    dateLabel: 'Yesterday',
  ),
  _NotificationItem(
    id: 'water-inspection',
    title: 'Water Connection Inspection Schedule',
    message:
        'New residential water connection inspections are processed within 10–21 working days depending on your ward.',
    category: 'Service Update',
    dateLabel: '2 days ago',
  ),
  _NotificationItem(
    id: 'checklist-feature',
    title: 'Save Your Document Checklists',
    message:
        'Use the Document Checklist screen to mark required papers as completed and save your progress offline.',
    category: 'Tip',
    dateLabel: '1 week ago',
  ),
];

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  static const _readIdsKey = 'urbania_read_notifications';
  Set<String> _readIds = {};
  bool _unreadOnly = false;

  @override
  void initState() {
    super.initState();
    _loadReadState();
  }

  Future<void> _loadReadState() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList(_readIdsKey) ?? [];
    if (mounted) {
      setState(() => _readIds = saved.toSet());
    }
  }

  Future<void> _saveReadState() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_readIdsKey, _readIds.toList());
  }

  Future<void> _toggleRead(String id) async {
    setState(() {
      if (_readIds.contains(id)) {
        _readIds.remove(id);
      } else {
        _readIds.add(id);
      }
    });
    await _saveReadState();
  }

  Future<void> _markAllRead() async {
    setState(() {
      _readIds = _notifications.map((n) => n.id).toSet();
    });
    await _saveReadState();
  }

  @override
  Widget build(BuildContext context) {
    final unreadCount =
        _notifications.where((n) => !_readIds.contains(n.id)).length;
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        actions: [
          if (unreadCount > 0)
            TextButton(
              onPressed: _markAllRead,
              child: const Text('Mark all read'),
            ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          Card(
            color: AppTheme.primaryNavy,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  const Icon(Icons.notifications_active_outlined,
                      color: Colors.white, size: 28),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      unreadCount == 0
                          ? 'You are all caught up!'
                          : '$unreadCount unread notification${unreadCount == 1 ? '' : 's'}',
                      style: textTheme.titleMedium?.copyWith(
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              ChoiceChip(
                selected: !_unreadOnly,
                label: const Text('All'),
                onSelected: (_) => setState(() => _unreadOnly = false),
              ),
              const SizedBox(width: 8),
              ChoiceChip(
                selected: _unreadOnly,
                label: Text('Unread ($unreadCount)'),
                onSelected: (_) => setState(() => _unreadOnly = true),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ..._notifications
              .where((item) => !_unreadOnly || !_readIds.contains(item.id))
              .map((item) {
            final isRead = _readIds.contains(item.id);
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                color: isRead
                    ? null
                    : AppTheme.primaryNavy.withValues(alpha: 0.05),
                child: InkWell(
                  onTap: () => _toggleRead(item.id),
                  borderRadius: BorderRadius.circular(16),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 5),
                          child: Icon(
                            isRead
                                ? Icons.mark_email_read_outlined
                                : Icons.circle,
                            size: isRead ? 18 : 10,
                            color: isRead
                                ? colorScheme.outline
                                : AppTheme.accentGold,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      item.title,
                                      style: textTheme.titleSmall?.copyWith(
                                        fontWeight: isRead
                                            ? FontWeight.w600
                                            : FontWeight.w800,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    item.dateLabel,
                                    style: textTheme.bodySmall?.copyWith(
                                      color: colorScheme.onSurfaceVariant,
                                      fontSize: 11.5,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(
                                item.message,
                                style: textTheme.bodyMedium?.copyWith(
                                  color: colorScheme.onSurfaceVariant,
                                  fontSize: 13.5,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                '${item.category} • ${isRead ? 'Read' : 'Unread (tap to mark read)'}',
                                style: TextStyle(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w600,
                                  color: isRead
                                      ? colorScheme.outline
                                      : AppTheme.secondaryTeal,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
