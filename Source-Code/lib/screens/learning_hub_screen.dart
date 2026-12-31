import 'package:material_ui/material_ui.dart';

import '../data/learning_data.dart';
import '../services/storage_service.dart';

class LearningHubScreen extends StatefulWidget {
  const LearningHubScreen({super.key});

  @override
  State<LearningHubScreen> createState() => _LearningHubScreenState();
}

class _LearningHubScreenState extends State<LearningHubScreen> {
  final StorageService _storage = StorageService();
  int _segment = 0; // 0: Lessons, 1: Quiz, 2: Glossary
  Set<String> _completedLessons = <String>{};
  int _bestQuizScore = 0;

  // Quiz state
  int _questionIndex = 0;
  int _currentScore = 0;
  int? _selectedOption;
  bool _quizFinished = false;

  // Glossary search
  String _glossaryQuery = '';

  @override
  void initState() {
    super.initState();
    _loadProgress();
  }

  Future<void> _loadProgress() async {
    final lessons = await _storage.loadCompletedLessons();
    final best = await _storage.loadQuizBestScore();
    if (!mounted) return;
    setState(() {
      _completedLessons = lessons;
      _bestQuizScore = best;
    });
  }

  Future<void> _toggleLesson(String id) async {
    final next = Set<String>.from(_completedLessons);
    if (next.contains(id)) {
      next.remove(id);
    } else {
      next.add(id);
    }
    setState(() => _completedLessons = next);
    await _storage.saveCompletedLessons(next);
  }

  Future<void> _selectQuizOption(int optionIndex) async {
    if (_selectedOption != null) return;
    final question = LearningData.quizQuestions[_questionIndex];
    final isCorrect = optionIndex == question.correctIndex;
    setState(() {
      _selectedOption = optionIndex;
      if (isCorrect) _currentScore++;
    });
  }

  Future<void> _nextQuestion() async {
    if (_questionIndex + 1 < LearningData.quizQuestions.length) {
      setState(() {
        _questionIndex++;
        _selectedOption = null;
      });
    } else {
      final newBest = _currentScore > _bestQuizScore ? _currentScore : _bestQuizScore;
      setState(() {
        _quizFinished = true;
        _bestQuizScore = newBest;
      });
      await _storage.saveQuizBestScore(newBest);
    }
  }

  void _restartQuiz() {
    setState(() {
      _questionIndex = 0;
      _currentScore = 0;
      _selectedOption = null;
      _quizFinished = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final totalLessons = LearningData.lessons.length;
    final doneLessons = _completedLessons.length;
    final progress = totalLessons == 0 ? 0.0 : doneLessons / totalLessons;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
      children: [
        Text(
          'Learning Centre',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 4),
        Text(
          'Build consumer law confidence with short lessons, a knowledge quiz, and a legal glossary.',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
        ),
        const SizedBox(height: 12),
        SegmentedButton<int>(
          segments: const [
            ButtonSegment(value: 0, icon: Icon(Icons.menu_book_outlined), label: Text('Lessons')),
            ButtonSegment(value: 1, icon: Icon(Icons.quiz_outlined), label: Text('Quiz')),
            ButtonSegment(value: 2, icon: Icon(Icons.abc_outlined), label: Text('Glossary')),
          ],
          selected: {_segment},
          onSelectionChanged: (sel) => setState(() => _segment = sel.first),
        ),
        const SizedBox(height: 14),
        if (_segment == 0) ...[
          Card(
            color: scheme.primaryContainer.withValues(alpha: 0.4),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Learning Progress: $doneLessons / $totalLessons',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                      ),
                      Text(
                        'Best Quiz: $_bestQuizScore / ${LearningData.quizQuestions.length}',
                        style: Theme.of(context).textTheme.labelMedium?.copyWith(
                              color: scheme.primary,
                              fontWeight: FontWeight.w700,
                            ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(value: progress, minHeight: 8),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          ...LearningData.lessons.map((lesson) {
            final isDone = _completedLessons.contains(lesson.id);
            return Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ExpansionTile(
                leading: Checkbox(
                  value: isDone,
                  onChanged: (_) => _toggleLesson(lesson.id),
                ),
                title: Text(
                  lesson.title,
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    decoration: isDone ? TextDecoration.lineThrough : null,
                  ),
                ),
                subtitle: Text(lesson.duration),
                childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(lesson.summary),
                  ),
                  const SizedBox(height: 10),
                  ...lesson.takeaways.map(
                    (t) => Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.check_circle_outline, size: 18, color: scheme.primary),
                          const SizedBox(width: 8),
                          Expanded(child: Text(t)),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Align(
                    alignment: Alignment.centerRight,
                    child: FilledButton.tonal(
                      onPressed: () => _toggleLesson(lesson.id),
                      child: Text(isDone ? 'Mark Incomplete' : 'Mark Completed'),
                    ),
                  ),
                ],
              ),
            );
          }),
        ] else if (_segment == 1)
          _buildQuiz(context)
        else
          _buildGlossary(context),
      ],
    );
  }

  Widget _buildQuiz(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final questions = LearningData.quizQuestions;

    if (_quizFinished) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Icon(Icons.emoji_events_outlined, size: 48, color: scheme.primary),
              const SizedBox(height: 10),
              Text(
                'Quiz Complete!',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 6),
              Text(
                'Your Score: $_currentScore / ${questions.length}  (Best: $_bestQuizScore / ${questions.length})',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: _restartQuiz,
                icon: const Icon(Icons.replay),
                label: const Text('Retake Quiz'),
              ),
            ],
          ),
        ),
      );
    }

    final q = questions[_questionIndex];
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Question ${_questionIndex + 1} of ${questions.length}',
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: scheme.primary,
                    fontWeight: FontWeight.w700,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              q.question,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 14),
            for (var i = 0; i < q.options.length; i++) ...[
              Builder(
                builder: (context) {
                  final answered = _selectedOption != null;
                  final isSelected = _selectedOption == i;
                  final isCorrect = i == q.correctIndex;
                  Color? bg;
                  if (answered && isCorrect) {
                    bg = Colors.teal.withValues(alpha: 0.16);
                  } else if (answered && isSelected && !isCorrect) {
                    bg = scheme.errorContainer;
                  }
                  return Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        backgroundColor: bg,
                        alignment: Alignment.centerLeft,
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                      ),
                      onPressed: answered ? null : () => _selectQuizOption(i),
                      child: Text(q.options[i]),
                    ),
                  );
                },
              ),
            ],
            if (_selectedOption != null) ...[
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: scheme.secondaryContainer.withValues(alpha: 0.45),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(q.explanation),
              ),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: _nextQuestion,
                child: Text(_questionIndex + 1 < questions.length ? 'Next Question' : 'See Results'),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildGlossary(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final q = _glossaryQuery.trim().toLowerCase();
    final filtered = LearningData.glossary.where((g) {
      if (q.isEmpty) return true;
      return g.term.toLowerCase().contains(q) || g.definition.toLowerCase().contains(q);
    }).toList();

    return Column(
      children: [
        TextField(
          onChanged: (v) => setState(() => _glossaryQuery = v),
          decoration: const InputDecoration(
            hintText: 'Search legal terms (e.g. Chargeback, UTR, Dark Pattern)',
            prefixIcon: Icon(Icons.search),
          ),
        ),
        const SizedBox(height: 12),
        ...filtered.map(
          (g) => Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    g.term,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: scheme.primary,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(g.definition),
                  const SizedBox(height: 6),
                  Text(
                    'Example: ${g.example}',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
