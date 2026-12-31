import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import '../widgets/info_card.dart';
import '../widgets/section_header.dart';
import 'reference_screen.dart';

class GuideScreen extends StatelessWidget {
  const GuideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Guide')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          const SectionHeader(title: 'Step-by-Step Procedure Guides'),
          const SizedBox(height: 10),
          const InfoCard(
            icon: Icons.badge_outlined,
            title: 'How to Apply for Certificates',
            subtitle: 'Birth, death, and marriage registration walkthrough',
            accentColor: AppTheme.primaryNavy,
            trailing: Icon(Icons.chevron_right),
          ),
          const SizedBox(height: 10),
          const InfoCard(
            icon: Icons.construction_outlined,
            title: 'Building & Trade Permits',
            subtitle: 'Plan approval, inspections, and renewal timelines',
            accentColor: AppTheme.secondaryTeal,
            trailing: Icon(Icons.chevron_right),
          ),
          const SizedBox(height: 10),
          const InfoCard(
            icon: Icons.home_work_outlined,
            title: 'Property Tax & Assessment',
            subtitle: 'How dues are calculated and how to claim rebates',
            accentColor: AppTheme.accentGold,
            trailing: Icon(Icons.chevron_right),
          ),
          const SizedBox(height: 22),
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
