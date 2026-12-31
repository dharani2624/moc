import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/municipality_services_data.dart';
import '../models/municipality_service.dart';
import '../theme/app_theme.dart';
import '../widgets/section_header.dart';

class ChecklistScreen extends StatefulWidget {
  const ChecklistScreen({super.key, this.initialServiceId});

  final String? initialServiceId;

  @override
  State<ChecklistScreen> createState() => _ChecklistScreenState();
}

class _ChecklistScreenState extends State<ChecklistScreen> {
  static const _prefix = 'urbania_checklist_';
  late MunicipalityService _selectedService;
  Set<String> _completedDocs = {};
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _selectedService = municipalityServices.firstWhere(
      (s) => s.id == widget.initialServiceId,
      orElse: () => municipalityServices.first,
    );
    _loadProgress();
  }

  String get _prefsKey => '$_prefix${_selectedService.id}';

  Future<void> _loadProgress() async {
    setState(() => _loading = true);
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList(_prefsKey) ?? [];
    if (!mounted) return;
    setState(() {
      _completedDocs = saved.toSet();
      _loading = false;
    });
  }

  Future<void> _toggleDoc(String doc) async {
    final updated = Set<String>.from(_completedDocs);
    if (updated.contains(doc)) {
      updated.remove(doc);
    } else {
      updated.add(doc);
    }
    setState(() => _completedDocs = updated);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_prefsKey, updated.toList());
  }

  Future<void> _resetChecklist() async {
    setState(() => _completedDocs = {});
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_prefsKey);
  }

  @override
  Widget build(BuildContext context) {
    final docs = _selectedService.requiredDocuments;
    final completedCount = docs.where(_completedDocs.contains).length;
    final pendingCount = docs.length - completedCount;
    final progress = docs.isEmpty ? 0.0 : completedCount / docs.length;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Document Checklist'),
        actions: [
          if (completedCount > 0)
            IconButton(
              tooltip: 'Reset checklist',
              onPressed: _resetChecklist,
              icon: const Icon(Icons.refresh),
            ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          SizedBox(
            height: 40,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: municipalityServices.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final service = municipalityServices[index];
                final isSelected = service.id == _selectedService.id;
                return ChoiceChip(
                  selected: isSelected,
                  label: Text(service.title),
                  onSelected: (_) {
                    if (!isSelected) {
                      setState(() => _selectedService = service);
                      _loadProgress();
                    }
                  },
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          Card(
            color: AppTheme.primaryNavy,
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.task_alt, color: Colors.white, size: 28),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          _selectedService.title,
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w700,
                                  ),
                        ),
                      ),
                      Text(
                        '$completedCount/${docs.length}',
                        style: const TextStyle(
                          color: AppTheme.accentGold,
                          fontWeight: FontWeight.w800,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 7,
                      backgroundColor: Colors.white.withValues(alpha: 0.2),
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        AppTheme.accentGold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    pendingCount == 0
                        ? 'All documents ready for submission!'
                        : '$pendingCount document${pendingCount == 1 ? '' : 's'} pending',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.white.withValues(alpha: 0.9),
                        ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          const SectionHeader(title: 'Required Documents'),
          const SizedBox(height: 10),
          if (_loading)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 32),
              child: Center(child: CircularProgressIndicator()),
            )
          else
            ...docs.map((doc) {
              final checked = _completedDocs.contains(doc);
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Card(
                  child: CheckboxListTile(
                    value: checked,
                    onChanged: (_) => _toggleDoc(doc),
                    controlAffinity: ListTileControlAffinity.leading,
                    activeColor: AppTheme.secondaryTeal,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    title: Text(
                      doc,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        decoration:
                            checked ? TextDecoration.lineThrough : null,
                        color: checked
                            ? colorScheme.onSurfaceVariant
                            : colorScheme.onSurface,
                      ),
                    ),
                    subtitle: Text(
                      checked ? 'Completed' : 'Pending',
                      style: TextStyle(
                        fontSize: 12.5,
                        color: checked
                            ? AppTheme.secondaryTeal
                            : AppTheme.accentGold,
                        fontWeight: FontWeight.w600,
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
