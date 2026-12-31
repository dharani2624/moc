import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import '../widgets/info_card.dart';

class ServicesScreen extends StatelessWidget {
  const ServicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const categories = ['All', 'Certificates', 'Permits', 'Property & Tax', 'Utilities'];

    return Scaffold(
      appBar: AppBar(title: const Text('Services')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          const TextField(
            decoration: InputDecoration(
              hintText: 'Search municipal services...',
              prefixIcon: Icon(Icons.search),
            ),
          ),
          const SizedBox(height: 14),
          SizedBox(
            height: 38,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                return FilterChip(
                  selected: index == 0,
                  label: Text(categories[index]),
                  onSelected: (_) {},
                );
              },
            ),
          ),
          const SizedBox(height: 18),
          const InfoCard(
            icon: Icons.badge_outlined,
            title: 'Birth Certificate',
            subtitle: 'Civil Registration • 5 steps • 7 days',
            accentColor: AppTheme.primaryNavy,
            trailing: Icon(Icons.chevron_right),
          ),
          const SizedBox(height: 10),
          const InfoCard(
            icon: Icons.home_work_outlined,
            title: 'Property Tax Assessment',
            subtitle: 'Revenue Dept • 4 steps • 10 days',
            accentColor: AppTheme.accentGold,
            trailing: Icon(Icons.chevron_right),
          ),
          const SizedBox(height: 10),
          const InfoCard(
            icon: Icons.storefront_outlined,
            title: 'Trade License Renewal',
            subtitle: 'Licensing Dept • 4 steps • 5 days',
            accentColor: AppTheme.secondaryTeal,
            trailing: Icon(Icons.chevron_right),
          ),
          const SizedBox(height: 10),
          const InfoCard(
            icon: Icons.water_drop_outlined,
            title: 'New Water Connection',
            subtitle: 'Water & Sanitation • 6 steps • 14 days',
            accentColor: Color(0xFF2D6A4F),
            trailing: Icon(Icons.chevron_right),
          ),
        ],
      ),
    );
  }
}
