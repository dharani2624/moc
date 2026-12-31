import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../theme/app_theme.dart';
import '../widgets/info_card.dart';
import '../widgets/section_header.dart';
import 'notifications_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.onExploreServices,
    required this.onOpenChecklist,
    required this.onOpenReference,
  });

  final VoidCallback onExploreServices;
  final VoidCallback onOpenChecklist;
  final VoidCallback onOpenReference;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
        children: [
          // Brand header & welcome message
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: AppTheme.primaryNavy,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.account_balance,
                  color: Colors.white,
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Welcome to ${AppConstants.appName}',
                      style: textTheme.titleLarge?.copyWith(fontSize: 20),
                    ),
                    Text(
                      'Find clear municipal steps & guidance',
                      style: textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const NotificationsScreen(),
                  ),
                ),
                tooltip: 'Notifications',
                icon: const Icon(Icons.notifications_outlined),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Search bar
          TextField(
            readOnly: true,
            onTap: onExploreServices,
            decoration: const InputDecoration(
              hintText: 'Search certificates, permits, taxes...',
              prefixIcon: Icon(Icons.search),
              suffixIcon: Icon(Icons.tune_outlined),
            ),
          ),
          const SizedBox(height: 18),

          // Quick access options
          const SectionHeader(title: 'Quick Access'),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _QuickAccessButton(
                  icon: Icons.checklist_outlined,
                  label: 'Checklist',
                  color: AppTheme.primaryNavy,
                  onTap: onOpenChecklist,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _QuickAccessButton(
                  icon: Icons.payments_outlined,
                  label: 'Fees',
                  color: AppTheme.accentGold,
                  onTap: onOpenReference,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _QuickAccessButton(
                  icon: Icons.schedule_outlined,
                  label: 'Hours',
                  color: AppTheme.secondaryTeal,
                  onTap: onOpenReference,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _QuickAccessButton(
                  icon: Icons.support_agent_outlined,
                  label: 'Helpline',
                  color: const Color(0xFF2D6A4F),
                  onTap: onOpenReference,
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),

          // Important announcements
          const SectionHeader(title: 'Important Announcements'),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppTheme.primaryNavy, AppTheme.secondaryTeal],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppTheme.accentGold,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'NOTICE',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      'Updated Schedule',
                      style: textTheme.bodySmall?.copyWith(
                        color: Colors.white.withValues(alpha: 0.85),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  'Property Tax Early Rebate Window Open',
                  style: textTheme.titleMedium?.copyWith(
                    color: Colors.white,
                    fontSize: 16.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Submit annual assessments before the deadline to avoid late penalties and claim early payment benefits.',
                  style: textTheme.bodySmall?.copyWith(
                    color: Colors.white.withValues(alpha: 0.9),
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          InfoCard(
            icon: Icons.campaign_outlined,
            title: 'Extended Saturday Help Desk',
            subtitle: 'Citizen counters open 9:30 AM – 2:00 PM for certificates.',
            accentColor: AppTheme.secondaryTeal,
            trailing: const Icon(Icons.chevron_right),
            onTap: onOpenReference,
          ),
          const SizedBox(height: 22),

          // Service categories
          SectionHeader(
            title: 'Service Categories',
            actionLabel: 'See all',
            onAction: onExploreServices,
          ),
          const SizedBox(height: 10),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.42,
            children: [
              _CategoryTile(
                icon: Icons.badge_outlined,
                label: 'Certificates',
                subtitle: 'Birth, Death & Marriage',
                color: AppTheme.primaryNavy,
                onTap: onExploreServices,
              ),
              _CategoryTile(
                icon: Icons.construction_outlined,
                label: 'Permits',
                subtitle: 'Building & Trade',
                color: AppTheme.secondaryTeal,
                onTap: onExploreServices,
              ),
              _CategoryTile(
                icon: Icons.home_work_outlined,
                label: 'Property & Tax',
                subtitle: 'Assessment & Dues',
                color: AppTheme.accentGold,
                onTap: onExploreServices,
              ),
              _CategoryTile(
                icon: Icons.water_drop_outlined,
                label: 'Utilities',
                subtitle: 'Water & Sanitation',
                color: const Color(0xFF2D6A4F),
                onTap: onExploreServices,
              ),
            ],
          ),
          const SizedBox(height: 22),

          // Frequently used services
          SectionHeader(
            title: 'Frequently Used Services',
            actionLabel: 'Browse',
            onAction: onExploreServices,
          ),
          const SizedBox(height: 10),
          InfoCard(
            icon: Icons.description_outlined,
            title: 'Birth Certificate Application',
            subtitle: '5 steps • 3 documents • Est. 7 working days',
            accentColor: AppTheme.primaryNavy,
            trailing: const Icon(Icons.chevron_right),
            onTap: onExploreServices,
          ),
          const SizedBox(height: 10),
          InfoCard(
            icon: Icons.storefront_outlined,
            title: 'Trade License Renewal',
            subtitle: '4 steps • 4 documents • Est. 5 working days',
            accentColor: AppTheme.secondaryTeal,
            trailing: const Icon(Icons.chevron_right),
            onTap: onExploreServices,
          ),
          const SizedBox(height: 10),
          InfoCard(
            icon: Icons.home_work_outlined,
            title: 'Property Tax Assessment',
            subtitle: '4 steps • 3 documents • Est. 10 working days',
            accentColor: AppTheme.accentGold,
            trailing: const Icon(Icons.chevron_right),
            onTap: onExploreServices,
          ),
        ],
      ),
    );
  }
}

class _QuickAccessButton extends StatelessWidget {
  const _QuickAccessButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: color, size: 20),
              ),
              const SizedBox(height: 6),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CategoryTile extends StatelessWidget {
  const _CategoryTile({
    required this.icon,
    required this.label,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: color, size: 20),
              ),
              const SizedBox(height: 10),
              Text(
                label,
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontSize: 15),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
