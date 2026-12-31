import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../services/auth_service.dart';
import '../theme/app_theme.dart';
import '../widgets/info_card.dart';
import '../widgets/section_header.dart';
import 'bookmarks_screen.dart';
import 'checklist_screen.dart';
import 'login_screen.dart';
import 'reference_screen.dart';
import 'register_screen.dart';
import 'user_dashboard_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _authService = AuthService();
  RegisteredUser? _currentUser;

  @override
  void initState() {
    super.initState();
    _loadCurrentUser();
  }

  Future<void> _loadCurrentUser() async {
    final user = await _authService.getCurrentUser();
    if (mounted) {
      setState(() => _currentUser = user);
    }
  }

  Future<void> _openLogin() async {
    final user = await Navigator.of(context).push<RegisteredUser>(
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
    if (user != null && mounted) {
      setState(() => _currentUser = user);
    }
  }

  Future<void> _openRegister() async {
    final user = await Navigator.of(context).push<RegisteredUser>(
      MaterialPageRoute(builder: (_) => const RegisterScreen()),
    );
    if (user != null && mounted) {
      setState(() => _currentUser = user);
    }
  }

  Future<void> _editProfile() async {
    final user = _currentUser;
    if (user == null) return;
    final nameController = TextEditingController(text: user.name);
    final mobileController = TextEditingController(text: user.mobile);
    final formKey = GlobalKey<FormState>();

    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Update Profile'),
        content: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: nameController,
                textCapitalization: TextCapitalization.words,
                validator: (v) =>
                    (v?.trim().length ?? 0) < 2 ? 'Enter a valid name.' : null,
                decoration: const InputDecoration(
                  labelText: 'Full Name',
                  prefixIcon: Icon(Icons.person_outline),
                ),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: mobileController,
                keyboardType: TextInputType.phone,
                validator: (v) {
                  final digits = (v ?? '').replaceAll(RegExp(r'\D'), '');
                  if (digits.length < 10 || digits.length > 15) {
                    return 'Enter a valid 10–15 digit number.';
                  }
                  return null;
                },
                decoration: const InputDecoration(
                  labelText: 'Mobile Number',
                  prefixIcon: Icon(Icons.phone_outlined),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () async {
              if (!(formKey.currentState?.validate() ?? false)) return;
              final res = await _authService.updateProfile(
                name: nameController.text,
                mobile: mobileController.text,
              );
              if (!dialogContext.mounted) return;
              Navigator.of(dialogContext).pop();
              if (!mounted) return;
              if (res.success && res.user != null) {
                setState(() => _currentUser = res.user);
              }
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(res.message ?? 'Profile updated.')),
              );
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  Future<void> _signOut() async {
    await _authService.signOut();
    if (!mounted) return;
    setState(() => _currentUser = null);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Signed out securely.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final user = _currentUser;

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 28,
                        backgroundColor:
                            AppTheme.primaryNavy.withValues(alpha: 0.12),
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
                            Text(
                              user?.name ?? 'Citizen Guest',
                              style: textTheme.titleMedium,
                            ),
                            const SizedBox(height: 2),
                            Text(
                              user != null
                                  ? user.email
                                  : '${AppConstants.appName} v${AppConstants.appVersion}',
                              style: textTheme.bodySmall?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                              ),
                            ),
                            if (user != null)
                              Text(
                                user.mobile,
                                style: textTheme.bodySmall?.copyWith(
                                  color: colorScheme.onSurfaceVariant,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  if (user == null)
                    Row(
                      children: [
                        Expanded(
                          child: FilledButton.icon(
                            onPressed: _openLogin,
                            icon: const Icon(Icons.login),
                            label: const Text('Sign In'),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: _openRegister,
                            icon: const Icon(Icons.person_add_outlined),
                            label: const Text('Register'),
                          ),
                        ),
                      ],
                    )
                  else
                    Row(
                      children: [
                        Expanded(
                          child: FilledButton.icon(
                            onPressed: _editProfile,
                            icon: const Icon(Icons.edit_outlined),
                            label: const Text('Edit Profile'),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: _signOut,
                            icon: const Icon(Icons.logout),
                            label: const Text('Sign Out'),
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 22),
          const SectionHeader(title: 'Saved & Quick Links'),
          const SizedBox(height: 10),
          InfoCard(
            icon: Icons.dashboard_outlined,
            title: 'Citizen Dashboard',
            subtitle: 'Service stats, updates, facilities & recent items',
            accentColor: AppTheme.primaryNavy,
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const UserDashboardScreen(),
              ),
            ),
          ),
          const SizedBox(height: 10),
          InfoCard(
            icon: Icons.bookmarks_outlined,
            title: 'Saved Bookmarks',
            subtitle: 'Quick access to your favorite services & guides',
            accentColor: AppTheme.accentGold,
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const BookmarksScreen(),
              ),
            ),
          ),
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
