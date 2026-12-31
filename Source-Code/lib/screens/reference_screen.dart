import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../theme/app_theme.dart';
import '../widgets/info_card.dart';
import '../widgets/section_header.dart';
import 'faq_screen.dart';

class ReferenceScreen extends StatefulWidget {
  const ReferenceScreen({super.key});

  @override
  State<ReferenceScreen> createState() => _ReferenceScreenState();
}

class _ReferenceScreenState extends State<ReferenceScreen> {
  static const _feedbackKey = 'urbania_feedback_history';
  final _formKey = GlobalKey<FormState>();
  final _messageController = TextEditingController();
  final _emailController = TextEditingController();
  String _topic = 'General Inquiry';
  bool _submitting = false;

  @override
  void dispose() {
    _messageController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _submitFeedback() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() => _submitting = true);

    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_feedbackKey);
    final list = <Map<String, dynamic>>[];
    if (raw != null && raw.isNotEmpty) {
      list.addAll(
        (jsonDecode(raw) as List<dynamic>).cast<Map<String, dynamic>>(),
      );
    }
    list.insert(0, {
      'topic': _topic,
      'email': _emailController.text.trim(),
      'message': _messageController.text.trim(),
      'timestamp': DateTime.now().toIso8601String(),
    });
    await prefs.setString(_feedbackKey, jsonEncode(list));

    if (!mounted) return;
    setState(() {
      _submitting = false;
      _messageController.clear();
      _emailController.clear();
      _topic = 'General Inquiry';
    });

    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        icon: const Icon(
          Icons.check_circle_outline,
          color: Color(0xFF2D6A4F),
          size: 40,
        ),
        title: const Text('Feedback Submitted'),
        content: const Text(
          'Thank you for helping improve Urbania. Your feedback has been recorded successfully.',
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Done'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const topics = [
      'General Inquiry',
      'Service Guide Correction',
      'Technical Issue',
      'Suggestion',
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Help & Support')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          const SectionHeader(title: 'Contact Information'),
          const SizedBox(height: 10),
          const InfoCard(
            icon: Icons.schedule_outlined,
            title: 'Municipal Office Hours',
            subtitle: 'Mon – Fri: 9:30 AM – 5:30 PM • Sat: 9:30 AM – 1:00 PM',
            accentColor: AppTheme.primaryNavy,
          ),
          const SizedBox(height: 10),
          const InfoCard(
            icon: Icons.support_agent_outlined,
            title: 'Citizen Helpline',
            subtitle: 'Toll-free: 1800-000-0100 • helpdesk@urbania.gov',
            accentColor: AppTheme.secondaryTeal,
          ),
          const SizedBox(height: 22),
          const SectionHeader(title: 'Quick Reference Guides'),
          const SizedBox(height: 10),
          InfoCard(
            icon: Icons.help_outline,
            title: 'Frequently Asked Questions',
            subtitle: 'Certificates, property tax, water supply & sanitation',
            accentColor: AppTheme.primaryNavy,
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const FaqScreen()),
            ),
          ),
          const SizedBox(height: 22),
          const SectionHeader(title: 'Submit Feedback'),
          const SizedBox(height: 10),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DropdownButtonFormField<String>(
                      initialValue: _topic,
                      decoration: const InputDecoration(
                        labelText: 'Topic',
                        prefixIcon: Icon(Icons.category_outlined),
                      ),
                      items: topics
                          .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                          .toList(),
                      onChanged: (value) {
                        if (value != null) setState(() => _topic = value);
                      },
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      validator: (v) {
                        final trimmed = v?.trim() ?? '';
                        if (trimmed.isEmpty) return null;
                        final regex =
                            RegExp(r'^[\w.\-+]+@([\w\-]+\.)+[\w\-]{2,}$');
                        return regex.hasMatch(trimmed)
                            ? null
                            : 'Enter a valid email address.';
                      },
                      decoration: const InputDecoration(
                        labelText: 'Email (Optional)',
                        prefixIcon: Icon(Icons.email_outlined),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _messageController,
                      maxLines: 4,
                      validator: (v) {
                        final trimmed = v?.trim() ?? '';
                        if (trimmed.isEmpty) {
                          return 'Please enter your feedback message.';
                        }
                        if (trimmed.length < 10) {
                          return 'Message must be at least 10 characters.';
                        }
                        return null;
                      },
                      decoration: const InputDecoration(
                        labelText: 'Your Feedback',
                        alignLabelWithHint: true,
                        hintText: 'Share a question, issue, or suggestion...',
                      ),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed: _submitting ? null : _submitFeedback,
                        icon: _submitting
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : const Icon(Icons.send_outlined),
                        label: const Text('Submit Feedback'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
