import 'package:material_ui/material_ui.dart';

import 'core/app_constants.dart';
import 'routes/app_routes.dart';
import 'screens/checklist_screen.dart';
import 'screens/guide_screen.dart';
import 'screens/home_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/quiz_screen.dart';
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
  final GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();
  bool _showSplash = true;
  int _selectedIndex = AppRoutes.homeIndex;

  void _openChecklist() {
    _navigatorKey.currentState?.push(
      MaterialPageRoute<void>(builder: (_) => const ChecklistScreen()),
    );
  }

  void _openReference() {
    _navigatorKey.currentState?.push(
      MaterialPageRoute<void>(builder: (_) => const ReferenceScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final destinations = <Widget>[
      HomeScreen(
        onExploreServices: () =>
            setState(() => _selectedIndex = AppRoutes.servicesIndex),
        onOpenChecklist: _openChecklist,
        onOpenReference: _openReference,
      ),
      const ServicesScreen(),
      const GuideScreen(),
      const QuizScreen(),
      const ProfileScreen(),
    ];

    return MaterialApp(
      navigatorKey: _navigatorKey,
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
                body: SafeArea(
                  top: false,
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 960),
                      child: IndexedStack(
                        index: _selectedIndex,
                        children: destinations,
                      ),
                    ),
                  ),
                ),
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
                      icon: Icon(Icons.menu_book_outlined),
                      selectedIcon: Icon(Icons.menu_book),
                      label: 'Guide',
                    ),
                    NavigationDestination(
                      icon: Icon(Icons.quiz_outlined),
                      selectedIcon: Icon(Icons.quiz),
                      label: 'Quiz',
                    ),
                    NavigationDestination(
                      icon: Icon(Icons.person_outline),
                      selectedIcon: Icon(Icons.person),
                      label: 'Profile',
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
