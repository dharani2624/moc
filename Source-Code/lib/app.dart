import 'package:material_ui/material_ui.dart';

import 'core/app_constants.dart';
import 'routes/app_routes.dart';
import 'screens/checklist_screen.dart';
import 'screens/home_screen.dart';
import 'screens/reference_screen.dart';
import 'screens/services_screen.dart';
import 'screens/splash_screen.dart';
import 'theme/app_theme.dart';

class UrbaniaApp extends StatefulWidget {
  const UrbaniaApp({super.key});

  @override
  State<UrbaniaApp> createState() => _UrbaniaAppState();
}

class _UrbaniaAppState extends State<UrbaniaApp> {
  final ThemeMode _themeMode = ThemeMode.system;
  bool _showSplash = true;
  int _selectedIndex = AppRoutes.homeIndex;

  @override
  Widget build(BuildContext context) {
    final destinations = <Widget>[
      HomeScreen(
        onExploreServices: () => setState(() => _selectedIndex = AppRoutes.servicesIndex),
        onOpenChecklist: () => setState(() => _selectedIndex = AppRoutes.checklistIndex),
        onOpenReference: () => setState(() => _selectedIndex = AppRoutes.referenceIndex),
      ),
      const ServicesScreen(),
      const ChecklistScreen(),
      const ReferenceScreen(),
    ];

    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      home: AnimatedSwitcher(
        duration: const Duration(milliseconds: 450),
        child: _showSplash
            ? SplashScreen(
                key: const ValueKey('splash'),
                onFinished: () => setState(() => _showSplash = false),
              )
            : Scaffold(
                key: const ValueKey('main-shell'),
                body: IndexedStack(index: _selectedIndex, children: destinations),
                bottomNavigationBar: NavigationBar(
                  selectedIndex: _selectedIndex,
                  onDestinationSelected: (index) =>
                      setState(() => _selectedIndex = index),
                  destinations: const [
                    NavigationDestination(
                      icon: Icon(Icons.home_outlined),
                      selectedIcon: Icon(Icons.home),
                      label: 'Home',
                    ),
                    NavigationDestination(
                      icon: Icon(Icons.account_balance_outlined),
                      selectedIcon: Icon(Icons.account_balance),
                      label: 'Services',
                    ),
                    NavigationDestination(
                      icon: Icon(Icons.checklist_outlined),
                      selectedIcon: Icon(Icons.checklist),
                      label: 'Checklist',
                    ),
                    NavigationDestination(
                      icon: Icon(Icons.menu_book_outlined),
                      selectedIcon: Icon(Icons.menu_book),
                      label: 'Reference',
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
