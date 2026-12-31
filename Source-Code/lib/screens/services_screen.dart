import 'package:material_ui/material_ui.dart';

import '../data/municipality_services_data.dart';
import '../models/municipality_service.dart';
import '../theme/app_theme.dart';
import '../widgets/info_card.dart';
import 'checklist_screen.dart';
import 'service_detail_screen.dart';

class _FaqItem {
  const _FaqItem(this.question, this.answer);
  final String question;
  final String answer;
}

const _faqs = [
  _FaqItem(
    'Where can I verify exact municipal fees?',
    'Fees vary by municipality. Always verify current rates on your local Urban Local Body (ULB) official portal or civic help desk.',
  ),
  _FaqItem(
    'How do I track my document checklist?',
    'Open the Document Checklist from the Home or Profile tab to check off required papers and save your progress.',
  ),
  _FaqItem(
    'Can I apply for a Birth or Death Certificate after 21 days?',
    'Yes, late registration is typically allowed by paying a prescribed late fee and submitting required verification documents.',
  ),
  _FaqItem(
    'Do I need an NOC for a new water connection as a tenant?',
    'Most municipalities require a No-Objection Certificate (NOC) from the property owner along with tenancy proof.',
  ),
];

class ServicesScreen extends StatefulWidget {
  const ServicesScreen({super.key});

  @override
  State<ServicesScreen> createState() => _ServicesScreenState();
}

class _ServicesScreenState extends State<ServicesScreen> {
  final _searchController = TextEditingController();
  String _query = '';
  String _filter = 'All';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  IconData _iconForService(String id) {
    switch (id) {
      case 'birth-certificate':
        return Icons.child_friendly_outlined;
      case 'death-certificate':
        return Icons.description_outlined;
      case 'property-tax':
        return Icons.home_work_outlined;
      case 'water-supply':
        return Icons.water_drop_outlined;
      case 'sanitation':
        return Icons.cleaning_services_outlined;
      case 'building-permission':
        return Icons.architecture_outlined;
      case 'trade-license':
        return Icons.storefront_outlined;
      default:
        return Icons.account_balance_outlined;
    }
  }

  Color _colorForService(String id) {
    switch (id) {
      case 'birth-certificate':
      case 'death-certificate':
        return AppTheme.primaryNavy;
      case 'property-tax':
        return AppTheme.accentGold;
      case 'water-supply':
      case 'sanitation':
        return const Color(0xFF2D6A4F);
      case 'building-permission':
      case 'trade-license':
      default:
        return AppTheme.secondaryTeal;
    }
  }

  void _openService(MunicipalityService service) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ServiceDetailScreen(
          service: service,
          icon: _iconForService(service.id),
          accentColor: _colorForService(service.id),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final normalized = _query.trim().toLowerCase();
    const filters = ['All', 'Services', 'Documents', 'Guides', 'FAQs'];

    final results = <Widget>[];

    // 1. Matching Services
    if (_filter == 'All' || _filter == 'Services') {
      for (final s in municipalityServices) {
        final match = normalized.isEmpty ||
            s.title.toLowerCase().contains(normalized) ||
            s.department.toLowerCase().contains(normalized) ||
            s.summary.toLowerCase().contains(normalized);
        if (match) {
          results.add(Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: InfoCard(
              icon: _iconForService(s.id),
              title: s.title,
              subtitle:
                  '${s.department} • ${s.steps.length} steps • ${s.estimatedTimeline}',
              accentColor: _colorForService(s.id),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => _openService(s),
            ),
          ));
        }
      }
    }

    // 2. Matching Documents
    if (normalized.isNotEmpty && (_filter == 'All' || _filter == 'Documents')) {
      for (final s in municipalityServices) {
        for (final doc in s.requiredDocuments) {
          if (doc.toLowerCase().contains(normalized)) {
            results.add(Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: InfoCard(
                icon: Icons.folder_outlined,
                title: doc,
                subtitle: 'Document required for ${s.title}',
                accentColor: AppTheme.accentGold,
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => ChecklistScreen(initialServiceId: s.id),
                  ),
                ),
              ),
            ));
          }
        }
      }
    }

    // 3. Matching Guides
    if (normalized.isNotEmpty && (_filter == 'All' || _filter == 'Guides')) {
      for (final s in municipalityServices) {
        for (final step in s.steps) {
          if (step.toLowerCase().contains(normalized)) {
            results.add(Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: InfoCard(
                icon: Icons.menu_book_outlined,
                title: '${s.title} Step',
                subtitle: step,
                accentColor: AppTheme.secondaryTeal,
                trailing: const Icon(Icons.chevron_right),
                onTap: () => _openService(s),
              ),
            ));
          }
        }
      }
    }

    // 4. Matching FAQs
    if (_filter == 'FAQs' || (normalized.isNotEmpty && _filter == 'All')) {
      for (final faq in _faqs) {
        final match = normalized.isEmpty ||
            faq.question.toLowerCase().contains(normalized) ||
            faq.answer.toLowerCase().contains(normalized);
        if (match) {
          results.add(Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: InfoCard(
              icon: Icons.help_outline,
              title: faq.question,
              subtitle: faq.answer,
              accentColor: AppTheme.primaryNavy,
            ),
          ));
        }
      }
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Services & Search')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          TextField(
            controller: _searchController,
            onChanged: (value) => setState(() => _query = value),
            decoration: InputDecoration(
              hintText: 'Search services, documents, guides, FAQs...',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: _query.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () {
                        _searchController.clear();
                        setState(() => _query = '');
                      },
                    )
                  : null,
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 38,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: filters.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final label = filters[index];
                return FilterChip(
                  selected: _filter == label,
                  label: Text(label),
                  onSelected: (_) => setState(() => _filter = label),
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          if (results.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 48, horizontal: 20),
              child: Column(
                children: [
                  Icon(
                    Icons.search_off_outlined,
                    size: 48,
                    color: Theme.of(context).colorScheme.outline,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'No results found',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Try searching for a service name, document, step, or FAQ keyword.',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            )
          else
            ...results,
        ],
      ),
    );
  }
}
