import 'package:material_ui/material_ui.dart';

import '../data/municipality_services_data.dart';
import '../models/municipality_service.dart';
import '../theme/app_theme.dart';
import '../widgets/info_card.dart';
import 'service_detail_screen.dart';

class ServicesScreen extends StatefulWidget {
  const ServicesScreen({super.key});

  @override
  State<ServicesScreen> createState() => _ServicesScreenState();
}

class _ServicesScreenState extends State<ServicesScreen> {
  final _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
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
        return Icons.account_balance_outlined;
    }
  }

  Color _colorForService(String id) {
    switch (id) {
      case 'birth-certificate':
      case 'death-certificate':
        return AppTheme.primaryNavy;
      case 'property-tax':
        return AppTheme.accentGold;
      case 'water-supply':
      case 'sanitation':
        return const Color(0xFF2D6A4F);
      case 'building-permission':
      case 'trade-license':
      default:
        return AppTheme.secondaryTeal;
    }
  }

  void _openService(MunicipalityService service) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ServiceDetailScreen(
          service: service,
          icon: _iconForService(service.id),
          accentColor: _colorForService(service.id),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final normalized = _query.trim().toLowerCase();
    final filtered = municipalityServices.where((service) {
      if (normalized.isEmpty) return true;
      return service.title.toLowerCase().contains(normalized) ||
          service.department.toLowerCase().contains(normalized) ||
          service.summary.toLowerCase().contains(normalized);
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Services')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          TextField(
            controller: _searchController,
            onChanged: (value) => setState(() => _query = value),
            decoration: InputDecoration(
              hintText: 'Search municipal services...',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: _query.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () {
                        _searchController.clear();
                        setState(() => _query = '');
                      },
                    )
                  : null,
            ),
          ),
          const SizedBox(height: 16),
          if (filtered.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 40),
              child: Center(
                child: Text('No municipal services match your search.'),
              ),
            )
          else
            ...filtered.map(
              (service) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: InfoCard(
                  icon: _iconForService(service.id),
                  title: service.title,
                  subtitle:
                      '${service.department} • ${service.steps.length} steps • ${service.estimatedTimeline}',
                  accentColor: _colorForService(service.id),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => _openService(service),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
