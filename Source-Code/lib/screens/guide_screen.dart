import 'package:material_ui/material_ui.dart';

import '../data/municipality_services_data.dart';
import '../models/municipality_service.dart';
import '../theme/app_theme.dart';
import '../widgets/info_card.dart';
import '../widgets/section_header.dart';
import 'reference_screen.dart';

class GuideScreen extends StatelessWidget {
  const GuideScreen({super.key});

  String _exampleForService(String id) {
    switch (id) {
      case 'birth-certificate':
        return 'Example: Parents of a newborn at City Hospital collect the discharge summary within a week, upload both IDs on the municipal portal, and receive the certified Birth Certificate without late fees.';
      case 'death-certificate':
        return 'Example: A family member brings the hospital cause-of-death slip and their government ID to the Civil Registrar desk to obtain an official copy for bank and insurance claims.';
      case 'property-tax':
        return 'Example: A homeowner enters last year\'s assessment number online, checks the annual calculation, applies the early-payment rebate if active, and saves the digital receipt.';
      case 'water-supply':
        return 'Example: A new house owner submits the ownership deed, tax receipt, and site sketch, schedules the engineer inspection, pays the meter charge, and receives a consumer ID.';
      case 'sanitation':
        return 'Example: A resident reports a blocked street drain by sharing the ward number, nearby landmark, and a quick photo to receive a trackable request ID.';
      case 'building-permission':
        return 'Example: Before adding a second floor, a homeowner hires a licensed architect to draw compliant plans and submits them with the land deed for town-planning approval.';
      case 'trade-license':
        return 'Example: A neighborhood bakery owner attaches the shop rent agreement, owner ID, and hygiene NOC to renew the annual trade license before expiry.';
      default:
        return 'Tip: Keep digital and physical copies of all submitted forms and receipts for future reference.';
    }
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
        return Icons.menu_book_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Guide')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          const SectionHeader(title: 'Step-by-Step Procedure Guides'),
          const SizedBox(height: 10),
          ...municipalityServices.map(
            (service) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: InfoCard(
                icon: _iconForService(service.id),
                title: service.title,
                subtitle:
                    '${service.steps.length} numbered steps • Practical example included',
                accentColor: AppTheme.primaryNavy,
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => _StepByStepDetailScreen(
                      service: service,
                      exampleText: _exampleForService(service.id),
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          const SectionHeader(title: 'Reference Information'),
          const SizedBox(height: 10),
          InfoCard(
            icon: Icons.menu_book_outlined,
            title: 'Office Hours, Fees & Helpline',
            subtitle: 'Open full quick reference directory',
            accentColor: const Color(0xFF2D6A4F),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const ReferenceScreen()),
            ),
          ),
        ],
      ),
    );
  }
}

class _StepByStepDetailScreen extends StatelessWidget {
  const _StepByStepDetailScreen({
    required this.service,
    required this.exampleText,
  });

  final MunicipalityService service;
  final String exampleText;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: Text('${service.title} Guide')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 28),
        children: [
          Card(
            color: AppTheme.primaryNavy,
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'PRACTICAL EXAMPLE',
                    style: TextStyle(
                      color: AppTheme.accentGold,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.6,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    exampleText,
                    style: textTheme.bodyMedium?.copyWith(
                      color: Colors.white.withValues(alpha: 0.94),
                      height: 1.45,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          const SectionHeader(title: 'Follow These Numbered Steps'),
          const SizedBox(height: 10),
          ...service.steps.asMap().entries.map(
                (entry) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CircleAvatar(
                            radius: 14,
                            backgroundColor:
                                AppTheme.secondaryTeal.withValues(alpha: 0.14),
                            child: Text(
                              '${entry.key + 1}',
                              style: const TextStyle(
                                color: AppTheme.secondaryTeal,
                                fontWeight: FontWeight.w800,
                                fontSize: 13,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              entry.value,
                              style: textTheme.bodyMedium?.copyWith(
                                height: 1.45,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
        ],
      ),
    );
  }
}

