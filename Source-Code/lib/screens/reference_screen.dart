import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import '../widgets/info_card.dart';
import '../widgets/section_header.dart';

class ReferenceScreen extends StatelessWidget {
  const ReferenceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Reference')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: const [
          InfoCard(
            icon: Icons.schedule_outlined,
            title: 'Municipal Office Hours',
            subtitle: 'Mon – Fri: 9:30 AM – 5:30 PM • Sat: 9:30 AM – 1:00 PM',
            accentColor: AppTheme.primaryNavy,
          ),
          SizedBox(height: 10),
          InfoCard(
            icon: Icons.support_agent_outlined,
            title: 'Citizen Helpline',
            subtitle: 'Toll-free: 1800-000-0100 • helpdesk@urbania.gov',
            accentColor: AppTheme.secondaryTeal,
          ),
          SizedBox(height: 22),
          SectionHeader(title: 'Quick Reference Guides'),
          SizedBox(height: 10),
          InfoCard(
            icon: Icons.payments_outlined,
            title: 'Fee Schedules',
            subtitle: 'Standard charges for certificates, permits & renewals',
            accentColor: AppTheme.accentGold,
            trailing: Icon(Icons.chevron_right),
          ),
          SizedBox(height: 10),
          InfoCard(
            icon: Icons.help_outline,
            title: 'Frequently Asked Questions',
            subtitle: 'Common timelines, appeals, and submission tips',
            accentColor: AppTheme.primaryNavy,
            trailing: Icon(Icons.chevron_right),
          ),
        ],
      ),
    );
  }
}
