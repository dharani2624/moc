import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import '../widgets/info_card.dart';
import '../widgets/section_header.dart';
import 'faq_screen.dart';

class ReferenceScreen extends StatelessWidget {
  const ReferenceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Reference')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          const InfoCard(
            icon: Icons.schedule_outlined,
            title: 'Municipal Office Hours',
            subtitle: 'Mon – Fri: 9:30 AM – 5:30 PM • Sat: 9:30 AM – 1:00 PM',
            accentColor: AppTheme.primaryNavy,
          ),
          const SizedBox(height: 10),
          const InfoCard(
            icon: Icons.support_agent_outlined,
            title: 'Citizen Helpline',
            subtitle: 'Toll-free: 1800-000-0100 • helpdesk@urbania.gov',
            accentColor: AppTheme.secondaryTeal,
          ),
          const SizedBox(height: 22),
          const SectionHeader(title: 'Quick Reference Guides'),
          const SizedBox(height: 10),
          const InfoCard(
            icon: Icons.payments_outlined,
            title: 'Fee Schedules',
            subtitle: 'Verify current charges with your local municipality office',
            accentColor: AppTheme.accentGold,
            trailing: Icon(Icons.chevron_right),
          ),
          const SizedBox(height: 10),
          InfoCard(
            icon: Icons.help_outline,
            title: 'Frequently Asked Questions',
            subtitle: 'Certificates, property tax, water supply & sanitation',
            accentColor: AppTheme.primaryNavy,
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const FaqScreen()),
            ),
          ),
        ],
      ),
    );
  }
}
