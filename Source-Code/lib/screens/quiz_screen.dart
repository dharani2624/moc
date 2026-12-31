import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../theme/app_theme.dart';
import '../widgets/info_card.dart';
import '../widgets/section_header.dart';

class _QuizQuestion {
  const _QuizQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}

class _QuizResultRecord {
  const _QuizResultRecord({
    required this.level,
    required this.score,
    required this.total,
    required this.timestamp,
  });

  final String level;
  final int score;
  final int total;
  final String timestamp;

  int get incorrect => total - score;

  Map<String, dynamic> toJson() => {
        'level': level,
        'score': score,
        'total': total,
        'timestamp': timestamp,
      };

  factory _QuizResultRecord.fromJson(Map<String, dynamic> json) =>
      _QuizResultRecord(
        level: json['level'] as String,
        score: json['score'] as int,
        total: json['total'] as int,
        timestamp: json['timestamp'] as String,
      );
}

const _quizResultsKey = 'urbania_quiz_results';

const Map<String, List<_QuizQuestion>> _quizBank = {
  'Easy': [
    _QuizQuestion(
      question: 'Which office usually issues a Birth Certificate?',
      options: [
        'Civil Registration / Municipality Office',
        'Traffic Police Department',
        'Post Office',
        'Local Bank Branch',
      ],
      correctIndex: 0,
      explanation:
          'Birth certificates are issued by the Civil Registration wing of the local municipality.',
    ),
    _QuizQuestion(
      question: 'Which document is commonly required for identity verification?',
      options: [
        'Movie ticket',
        'Government photo ID',
        'Shopping receipt',
        'Library bookmark',
      ],
      correctIndex: 1,
      explanation:
          'A government-issued photo ID is standard for verifying the applicant identity.',
    ),
    _QuizQuestion(
      question: 'What is the purpose of a Property Tax receipt?',
      options: [
        'Vehicle insurance proof',
        'Proof of municipal property tax payment',
        'Passport renewal',
        'School admission form',
      ],
      correctIndex: 1,
      explanation:
          'A property tax receipt confirms your annual municipal tax dues are paid.',
    ),
  ],
  'Medium': [
    _QuizQuestion(
      question: 'Who should generally submit a Building Permission plan?',
      options: [
        'Any passerby',
        'A licensed architect or engineer on behalf of the owner',
        'A courier service',
        'Only a tenant without owner consent',
      ],
      correctIndex: 1,
      explanation:
          'Building plans must be drawn and signed by a licensed architect or structural engineer.',
    ),
    _QuizQuestion(
      question:
          'What may a tenant need when applying for a new water connection?',
      options: [
        'No-Objection Certificate (NOC) from the property owner',
        'Driving test score',
        'Gym membership card',
        'Flight itinerary',
      ],
      correctIndex: 0,
      explanation:
          'Most municipalities require an owner NOC along with tenancy proof for tenant applications.',
    ),
    _QuizQuestion(
      question:
          'Why should you check your local Urban Local Body (ULB) portal before applying?',
      options: [
        'Fees, timelines, and exact document lists can vary by municipality',
        'To book cinema seats',
        'To change phone wallpapers',
        'Municipal rules are identical in every city worldwide',
      ],
      correctIndex: 0,
      explanation:
          'Always verify exact fees, deadlines, and document lists with your local municipality.',
    ),
  ],
  'Difficult': [
    _QuizQuestion(
      question:
          'Which department typically reviews land-use compliance and floor extensions?',
      options: [
        'Town Planning Department',
        'Cultural Affairs Wing',
        'Public Library Board',
        'Sports Council',
      ],
      correctIndex: 0,
      explanation:
          'The Town Planning Department evaluates building bylaws, zoning, and floor extensions.',
    ),
    _QuizQuestion(
      question:
          'Which additional clearance may be required for a food-based Trade License?',
      options: [
        'Health / Fire No-Objection Certificate (NOC)',
        'International driver permit',
        'College sports certificate',
        'Library card',
      ],
      correctIndex: 0,
      explanation:
          'Food and manufacturing units often require Health and/or Fire NOCs before licensing.',
    ),
    _QuizQuestion(
      question:
          'Which document initiates an official Death Certificate registration?',
      options: [
        'Medical certificate of cause of death',
        'Utility bill only',
        'Bank passbook',
        'Electricity meter photo',
      ],
      correctIndex: 0,
      explanation:
          'A medical cause-of-death certificate from a hospital or doctor initiates registration.',
    ),
  ],
};

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  List<_QuizResultRecord> _history = [];

  @override
  void initState() {
    super.initState();
    _loadHistory();
  }

  Future<void> _loadHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_quizResultsKey);
    if (raw == null || raw.isEmpty) return;
    final list = (jsonDecode(raw) as List<dynamic>)
        .map((e) => _QuizResultRecord.fromJson(e as Map<String, dynamic>))
        .toList();
    if (mounted) {
      setState(() => _history = list);
    }
  }

  Future<void> _startQuiz(String level, Color color) async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => _QuizSessionScreen(
          level: level,
          questions: _quizBank[level] ?? const [],
          accentColor: color,
        ),
      ),
    );
    _loadHistory();
  }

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
                  'Choose a difficulty level to practice municipal procedures with instant answer validation.',
                  style: textTheme.bodyMedium?.copyWith(
                    color: Colors.white.withValues(alpha: 0.88),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          InfoCard(
            icon: Icons.sentiment_satisfied_outlined,
            title: 'Easy Level',
            subtitle: '3 questions • Basics of municipal services',
            accentColor: const Color(0xFF2D6A4F),
            trailing: const Icon(Icons.play_arrow_rounded),
            onTap: () => _startQuiz('Easy', const Color(0xFF2D6A4F)),
          ),
          const SizedBox(height: 10),
          InfoCard(
            icon: Icons.psychology_outlined,
            title: 'Medium Level',
            subtitle: '3 questions • Eligibility & document rules',
            accentColor: AppTheme.accentGold,
            trailing: const Icon(Icons.play_arrow_rounded),
            onTap: () => _startQuiz('Medium', AppTheme.accentGold),
          ),
          const SizedBox(height: 10),
          InfoCard(
            icon: Icons.workspace_premium_outlined,
            title: 'Difficult Level',
            subtitle: '3 questions • Departments & NOC clearances',
            accentColor: AppTheme.primaryNavy,
            trailing: const Icon(Icons.play_arrow_rounded),
            onTap: () => _startQuiz('Difficult', AppTheme.primaryNavy),
          ),
          if (_history.isNotEmpty) ...[
            const SizedBox(height: 24),
            const SectionHeader(title: 'Previous Results'),
            const SizedBox(height: 10),
            ..._history.take(5).map(
                  (r) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: InfoCard(
                      icon: Icons.history_outlined,
                      title: '${r.level} Quiz — ${r.score}/${r.total}',
                      subtitle:
                          'Correct: ${r.score} • Incorrect: ${r.incorrect} • ${r.timestamp}',
                      accentColor: AppTheme.secondaryTeal,
                    ),
                  ),
                ),
          ],
        ],
      ),
    );
  }
}

class _QuizSessionScreen extends StatefulWidget {
  const _QuizSessionScreen({
    required this.level,
    required this.questions,
    required this.accentColor,
  });

  final String level;
  final List<_QuizQuestion> questions;
  final Color accentColor;

  @override
  State<_QuizSessionScreen> createState() => _QuizSessionScreenState();
}

class _QuizSessionScreenState extends State<_QuizSessionScreen> {
  int _index = 0;
  int _score = 0;
  int? _selectedOption;
  final Map<int, int> _answers = {};
  bool _finished = false;

  void _selectOption(int optionIndex) {
    if (_selectedOption != null) return;
    final isCorrect = optionIndex == widget.questions[_index].correctIndex;
    setState(() {
      _selectedOption = optionIndex;
      _answers[_index] = optionIndex;
      if (isCorrect) _score++;
    });
  }

  Future<void> _saveResult() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_quizResultsKey);
    final list = <Map<String, dynamic>>[];
    if (raw != null && raw.isNotEmpty) {
      list.addAll((jsonDecode(raw) as List<dynamic>).cast<Map<String, dynamic>>());
    }
    final now = DateTime.now();
    final label =
        '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
    list.insert(
      0,
      _QuizResultRecord(
        level: widget.level,
        score: _score,
        total: widget.questions.length,
        timestamp: label,
      ).toJson(),
    );
    await prefs.setString(_quizResultsKey, jsonEncode(list));
  }

  Future<void> _next() async {
    if (_index + 1 >= widget.questions.length) {
      await _saveResult();
      if (mounted) setState(() => _finished = true);
    } else {
      setState(() {
        _index++;
        _selectedOption = null;
      });
    }
  }

  void _restart() {
    setState(() {
      _index = 0;
      _score = 0;
      _selectedOption = null;
      _answers.clear();
      _finished = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    if (_finished) {
      final total = widget.questions.length;
      final incorrect = total - _score;

      return Scaffold(
        appBar: AppBar(title: Text('${widget.level} Quiz Results')),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 28),
          children: [
            Card(
              color: AppTheme.primaryNavy,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const Icon(
                      Icons.emoji_events_outlined,
                      size: 46,
                      color: AppTheme.accentGold,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Total Score: $_score / $total',
                      style: textTheme.headlineSmall?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _ResultBadge(
                          label: 'Correct',
                          value: '$_score',
                          color: const Color(0xFF2D6A4F),
                        ),
                        const SizedBox(width: 12),
                        _ResultBadge(
                          label: 'Incorrect',
                          value: '$incorrect',
                          color: Theme.of(context).colorScheme.error,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            const SectionHeader(title: 'Answer Review & Explanations'),
            const SizedBox(height: 10),
            ...widget.questions.asMap().entries.map((entry) {
              final i = entry.key;
              final q = entry.value;
              final picked = _answers[i];
              final isCorrect = picked == q.correctIndex;
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              isCorrect ? Icons.check_circle : Icons.cancel,
                              color: isCorrect
                                  ? const Color(0xFF2D6A4F)
                                  : Theme.of(context).colorScheme.error,
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                q.question,
                                style: textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Correct answer: ${q.options[q.correctIndex]}',
                          style: textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF2D6A4F),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(q.explanation, style: textTheme.bodySmall),
                      ],
                    ),
                  ),
                ),
              );
            }),
            const SizedBox(height: 14),
            FilledButton(
              onPressed: _restart,
              child: const Text('Retry Quiz'),
            ),
            const SizedBox(height: 8),
            OutlinedButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Previous Results & Levels'),
            ),
          ],
        ),
      );
    }

    final q = widget.questions[_index];
    final answered = _selectedOption != null;

    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.level} (${_index + 1}/${widget.questions.length})'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 28),
        children: [
          LinearProgressIndicator(
            value: (_index + 1) / widget.questions.length,
            minHeight: 6,
            borderRadius: BorderRadius.circular(8),
            color: widget.accentColor,
          ),
          const SizedBox(height: 18),
          Text(
            q.question,
            style: textTheme.titleLarge?.copyWith(fontSize: 19),
          ),
          const SizedBox(height: 16),
          ...q.options.asMap().entries.map((entry) {
            final idx = entry.key;
            final text = entry.value;
            final isCorrect = idx == q.correctIndex;
            final isPicked = idx == _selectedOption;

            Color? borderColor;
            IconData? trailingIcon;
            if (answered) {
              if (isCorrect) {
                borderColor = const Color(0xFF2D6A4F);
                trailingIcon = Icons.check_circle;
              } else if (isPicked) {
                borderColor = Theme.of(context).colorScheme.error;
                trailingIcon = Icons.cancel;
              }
            }

            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                  side: BorderSide(
                    color: borderColor ?? AppTheme.lightBorder,
                    width: borderColor != null ? 1.8 : 1,
                  ),
                ),
                child: ListTile(
                  onTap: () => _selectOption(idx),
                  title: Text(text),
                  trailing: trailingIcon != null
                      ? Icon(trailingIcon, color: borderColor)
                      : null,
                ),
              ),
            );
          }),
          if (answered) ...[
            const SizedBox(height: 8),
            Card(
              color: AppTheme.primaryNavy.withValues(alpha: 0.08),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Text(q.explanation, style: textTheme.bodyMedium),
              ),
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: _next,
              child: Text(
                _index + 1 >= widget.questions.length
                    ? 'View Results'
                    : 'Next Question',
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _ResultBadge extends StatelessWidget {
  const _ResultBadge({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        '$label: $value',
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
