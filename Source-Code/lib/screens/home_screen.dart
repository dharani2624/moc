import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../theme/app_theme.dart';
import '../widgets/info_card.dart';
import '../widgets/section_header.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.onExploreServices,
  });

  final VoidCallback onExploreServices;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
        children: [
          Row(
            children: [
              Container(
                width: 42,
                height: 42,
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
                      AppConstants.appName,
                      style: textTheme.titleLarge?.copyWith(fontSize: 22),
                    ),
                    Text(
                      'Municipality Citizen Guide',
                      style: textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppTheme.primaryNavy, AppTheme.secondaryTeal],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'Official Procedure Hub',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Clear steps for every municipal service',
                  style: textTheme.titleLarge?.copyWith(
                    color: Colors.white,
                    fontSize: 21,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  AppConstants.appTagline,
                  style: textTheme.bodyMedium?.copyWith(
                    color: Colors.white.withValues(alpha: 0.88),
                  ),
                ),
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: onExploreServices,
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: AppTheme.primaryNavy,
                  ),
                  icon: const Icon(Icons.arrow_forward),
                  label: const Text('Explore Services'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const SectionHeader(title: 'Service Categories'),
          const SizedBox(height: 12),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.45,
            children: [
              _CategoryTile(
                icon: Icons.badge_outlined,
                label: 'Certificates',
                count: 'Birth, Death & More',
                color: AppTheme.primaryNavy,
                onTap: onExploreServices,
              ),
              _CategoryTile(
                icon: Icons.construction_outlined,
                label: 'Permits',
                count: 'Building & Trade',
                color: AppTheme.secondaryTeal,
                onTap: onExploreServices,
              ),
              _CategoryTile(
                icon: Icons.home_work_outlined,
                label: 'Property & Tax',
                count: 'Assessment & Dues',
                color: AppTheme.accentGold,
                onTap: onExploreServices,
              ),
              _CategoryTile(
                icon: Icons.water_drop_outlined,
                label: 'Utilities',
                count: 'Water & Sanitation',
                color: const Color(0xFF2D6A4F),
                onTap: onExploreServices,
              ),
            ],
          ),
          const SizedBox(height: 24),
          SectionHeader(
            title: 'Popular Guides',
            actionLabel: 'View all',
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
        ],
      ),
    );
  }
}

class _CategoryTile extends StatelessWidget {
  const _CategoryTile({
    required this.icon,
    required this.label,
    required this.count,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final String count;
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
                style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 15),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 2),
              Text(
                count,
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
