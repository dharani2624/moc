import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class _FaqEntry {
  const _FaqEntry({
    required this.category,
    required this.question,
    required this.answer,
  });

  final String category;
  final String question;
  final String answer;
}

const List<_FaqEntry> _faqEntries = [
  _FaqEntry(
    category: 'Certificates',
    question: 'Who can apply for a Birth Certificate?',
    answer:
        'Parents, legal guardians, or hospital authorities reporting a birth within municipality limits can apply through the Civil Registration wing.',
  ),
  _FaqEntry(
    category: 'Certificates',
    question: 'What is needed to register a Death Certificate?',
    answer:
        'A medical certificate of cause of death from a hospital or attending doctor, along with the applicant\'s government photo ID, is typically required.',
  ),
  _FaqEntry(
    category: 'Certificates',
    question: 'Can certificates be applied for after 21 days?',
    answer:
        'Yes. Most municipalities allow late registration with a prescribed late fee and additional verification. Confirm exact rules with your local ULB.',
  ),
  _FaqEntry(
    category: 'Property Tax',
    question: 'How do I find my Property Tax Assessment Number?',
    answer:
        'Check any previous property tax receipt or demand notice. For new properties, apply through the Revenue Department with ownership documents.',
  ),
  _FaqEntry(
    category: 'Property Tax',
    question: 'Are early-payment rebates available?',
    answer:
        'Many municipalities offer seasonal early-payment or senior-citizen rebates. Check your local Urban Local Body portal for current eligibility and deadlines.',
  ),
  _FaqEntry(
    category: 'Water Supply',
    question: 'Can a tenant apply for a new water connection?',
    answer:
        'Yes, in most municipalities a tenant can apply by providing tenancy proof along with a No-Objection Certificate (NOC) from the property owner.',
  ),
  _FaqEntry(
    category: 'Water Supply',
    question: 'How long does water connection activation take?',
    answer:
        'Timelines vary by municipality, typically 10–21 working days after site inspection and payment of meter/connection charges.',
  ),
  _FaqEntry(
    category: 'Sanitation',
    question: 'How do I report a blocked drain or uncollected waste?',
    answer:
        'Submit your ward number, street address, and a brief description (plus an optional photo) to receive a trackable service request ID.',
  ),
  _FaqEntry(
    category: 'Sanitation',
    question: 'Is there a fee for routine civic sanitation requests?',
    answer:
        'Routine civic sanitation requests such as waste pickup or drain clearing are generally free of charge.',
  ),
];

class FaqScreen extends StatefulWidget {
  const FaqScreen({super.key});

  @override
  State<FaqScreen> createState() => _FaqScreenState();
}

class _FaqScreenState extends State<FaqScreen> {
  static const _categories = [
    'All',
    'Certificates',
    'Property Tax',
    'Water Supply',
    'Sanitation',
  ];
  String _selectedCategory = 'All';

  @override
  Widget build(BuildContext context) {
    final filtered = _selectedCategory == 'All'
        ? _faqEntries
        : _faqEntries.where((f) => f.category == _selectedCategory).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('FAQs')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          SizedBox(
            height: 40,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _categories.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final cat = _categories[index];
                return ChoiceChip(
                  selected: _selectedCategory == cat,
                  label: Text(cat),
                  onSelected: (_) => setState(() => _selectedCategory = cat),
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          ...filtered.map(
            (faq) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                clipBehavior: Clip.antiAlias,
                child: ExpansionTile(
                  iconColor: AppTheme.primaryNavy,
                  title: Text(
                    faq.question,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                    ),
                  ),
                  subtitle: Text(
                    faq.category,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppTheme.secondaryTeal,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        faq.answer,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
