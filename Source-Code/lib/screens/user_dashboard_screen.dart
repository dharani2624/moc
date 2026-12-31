import 'package:material_ui/material_ui.dart';

import '../services/auth_service.dart';
import '../theme/app_theme.dart';
import '../widgets/info_card.dart';
import '../widgets/section_header.dart';
import 'checklist_screen.dart';
import 'reference_screen.dart';

class UserDashboardScreen extends StatefulWidget {
  const UserDashboardScreen({super.key});

  @override
  State<UserDashboardScreen> createState() => _UserDashboardScreenState();
}

class _UserDashboardScreenState extends State<UserDashboardScreen> {
  final _authService = AuthService();
  RegisteredUser? _user;

  @override
  void initState() {
    super.initState();
    _loadUser();
  }

  Future<void> _loadUser() async {
    final user = await _authService.getCurrentUser();
    if (mounted) setState(() => _user = user);
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final displayName = _user?.name ?? 'Citizen Guest';

    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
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
                Text(
                  'Hello, $displayName',
                  style: textTheme.titleLarge?.copyWith(color: Colors.white),
                ),
                const SizedBox(height: 6),
                Text(
                  'Here is your municipality service summary, updates, and local facilities.',
                  style: textTheme.bodyMedium?.copyWith(
                    color: Colors.white.withValues(alpha: 0.88),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),

          // Service information metrics
          Row(
            children: const [
              Expanded(
                child: _StatCard(
                  icon: Icons.account_balance_outlined,
                  value: '12+',
                  label: 'Services',
                  color: AppTheme.primaryNavy,
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: _StatCard(
                  icon: Icons.schedule_outlined,
                  value: '5–14d',
                  label: 'Avg. Time',
                  color: AppTheme.secondaryTeal,
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: _StatCard(
                  icon: Icons.location_city_outlined,
                  value: '4',
                  label: 'Facilities',
                  color: AppTheme.accentGold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),

          // Important updates
          const SectionHeader(title: 'Important Updates'),
          const SizedBox(height: 10),
          InfoCard(
            icon: Icons.campaign_outlined,
            title: 'Property Tax Early Rebate',
            subtitle: 'Pay dues before the deadline to claim eligible discounts.',
            accentColor: AppTheme.accentGold,
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const ReferenceScreen()),
            ),
          ),
          const SizedBox(height: 10),
          InfoCard(
            icon: Icons.verified_outlined,
            title: 'Saturday Help Desk Open',
            subtitle: 'Birth & trade certificate counters open 9:30 AM – 2:00 PM.',
            accentColor: AppTheme.secondaryTeal,
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const ReferenceScreen()),
            ),
          ),
          const SizedBox(height: 22),

          // Available facilities
          const SectionHeader(title: 'Available Facilities'),
          const SizedBox(height: 10),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 1.55,
            children: const [
              _FacilityCard(
                icon: Icons.support_agent_outlined,
                title: 'Citizen Help Desk',
                subtitle: 'Ground Floor, Hall A',
                color: AppTheme.primaryNavy,
              ),
              _FacilityCard(
                icon: Icons.water_drop_outlined,
                title: 'Water & Sanitation',
                subtitle: 'East Wing, Room 204',
                color: Color(0xFF2D6A4F),
              ),
              _FacilityCard(
                icon: Icons.payments_outlined,
                title: 'Payment Kiosk',
                subtitle: '24/7 Self-Service',
                color: AppTheme.accentGold,
              ),
              _FacilityCard(
                icon: Icons.folder_copy_outlined,
                title: 'Records Archive',
                subtitle: 'West Wing, Room 112',
                color: AppTheme.secondaryTeal,
              ),
            ],
          ),
          const SizedBox(height: 22),

          // Recently accessed services
          const SectionHeader(title: 'Recently Accessed'),
          const SizedBox(height: 10),
          InfoCard(
            icon: Icons.badge_outlined,
            title: 'Birth Certificate',
            subtitle: 'Viewed recently • 5 steps • 3 documents',
            accentColor: AppTheme.primaryNavy,
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const ChecklistScreen()),
            ),
          ),
          const SizedBox(height: 10),
          InfoCard(
            icon: Icons.storefront_outlined,
            title: 'Trade License Renewal',
            subtitle: 'Viewed recently • 4 steps • 4 documents',
            accentColor: AppTheme.secondaryTeal,
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const ChecklistScreen()),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.icon,
    required this.value,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String value;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
        child: Column(
          children: [
            Icon(icon, color: color, size: 22),
            const SizedBox(height: 6),
            Text(
              value,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                    fontSize: 17,
                  ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: Theme.of(context).textTheme.bodySmall,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

class _FacilityCard extends StatelessWidget {
  const _FacilityCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 22),
            const SizedBox(height: 8),
            Text(
              title,
              style: Theme.of(context)
                  .textTheme
                  .titleSmall
                  ?.copyWith(fontWeight: FontWeight.w700),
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
    );
  }
}
