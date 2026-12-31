import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import '../widgets/info_card.dart';

class QuizScreen extends StatelessWidget {
  const QuizScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Civic Quiz')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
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
                const Icon(Icons.quiz_outlined, color: Colors.white, size: 32),
                const SizedBox(height: 12),
                Text(
                  'Test Your Civic Knowledge',
                  style: textTheme.titleLarge?.copyWith(color: Colors.white),
                ),
                const SizedBox(height: 6),
                Text(
                  'Quick multiple-choice quizzes to help you learn municipal rules, documents, and deadlines.',
                  style: textTheme.bodyMedium?.copyWith(
                    color: Colors.white.withValues(alpha: 0.88),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          const InfoCard(
            icon: Icons.badge_outlined,
            title: 'Certificates Basics',
            subtitle: '5 questions • Beginner',
            accentColor: AppTheme.primaryNavy,
            trailing: Icon(Icons.play_arrow_rounded),
          ),
          const SizedBox(height: 10),
          const InfoCard(
            icon: Icons.home_work_outlined,
            title: 'Property & Tax Rules',
            subtitle: '5 questions • Intermediate',
            accentColor: AppTheme.accentGold,
            trailing: Icon(Icons.play_arrow_rounded),
          ),
          const SizedBox(height: 10),
          const InfoCard(
            icon: Icons.water_drop_outlined,
            title: 'Utilities & Permits',
            subtitle: '5 questions • Beginner',
            accentColor: AppTheme.secondaryTeal,
            trailing: Icon(Icons.play_arrow_rounded),
          ),
        ],
      ),
    );
  }
}
