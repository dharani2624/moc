import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../theme/app_theme.dart';
import '../widgets/info_card.dart';
import '../widgets/section_header.dart';
import 'checklist_screen.dart';
import 'reference_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: AppTheme.primaryNavy.withValues(alpha: 0.12),
                    child: const Icon(
                      Icons.person_outline,
                      color: AppTheme.primaryNavy,
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Citizen Guest', style: textTheme.titleMedium),
                        const SizedBox(height: 2),
                        Text(
                          '${AppConstants.appName} v${AppConstants.appVersion}',
                          style: textTheme.bodySmall?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 22),
          const SectionHeader(title: 'Saved & Quick Links'),
          const SizedBox(height: 10),
          InfoCard(
            icon: Icons.checklist_outlined,
            title: 'Document Checklist',
            subtitle: 'Track required papers for your applications',
            accentColor: AppTheme.primaryNavy,
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const ChecklistScreen()),
            ),
          ),
          const SizedBox(height: 10),
          InfoCard(
            icon: Icons.support_agent_outlined,
            title: 'Help & Reference',
            subtitle: 'Office hours, fee schedules, and helpline',
            accentColor: AppTheme.secondaryTeal,
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const ReferenceScreen()),
            ),
          ),
          const SizedBox(height: 10),
          const InfoCard(
            icon: Icons.info_outline,
            title: 'About Urbania',
            subtitle: AppConstants.appTagline,
            accentColor: AppTheme.accentGold,
          ),
        ],
      ),
    );
  }
}
