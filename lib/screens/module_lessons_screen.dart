import 'package:flutter/material.dart';

import '../data/modules_07_10_data.dart';
import '../services/user_preferences.dart';
import '../services/gamification_service.dart';
import '../theme/auvix_theme.dart';
import 'boss_quiz_screen.dart';

class ModuleLessonsScreen extends StatefulWidget {
  final int moduleNumber;
  final String moduleTitle;

  const ModuleLessonsScreen({
    super.key,
    required this.moduleNumber,
    required this.moduleTitle,
  });

  @override
  State<ModuleLessonsScreen> createState() => _ModuleLessonsScreenState();
}

class _ModuleLessonsScreenState extends State<ModuleLessonsScreen> {
  late final List<ModuleLessonData> lessons;
  late final List<BossQuestion> bossQuestions;

  Set<int> completedLessons = {};
  bool bossApproved = false;
  int? activeLesson;
  int? selectedAnswer;
  bool showResult = false;

  String get moduleCode => widget.moduleNumber.toString().padLeft(2, '0');

  String get moduleDescription {
    switch (widget.moduleNumber) {
      case 7:
        return 'Aprenda a distribuir seus investimentos e controlar a concentração de riscos.';
      case 8:
        return 'Conheça o mercado de ações, a B3, os dividendos e os riscos da renda variável.';
      case 9:
        return 'Entenda os fundos imobiliários, seus tipos, rendimentos e critérios de análise.';
      case 10:
        return 'Aprenda a construir patrimônio com planejamento, aportes e visão de longo prazo.';
      default:
        return 'Avance na sua jornada de educação financeira.';
    }
  }

  @override
  void initState() {
    super.initState();

    lessons = Modules0710Data.lessons[widget.moduleNumber] ?? [];
    bossQuestions = Modules0710Data.bossQuestions[widget.moduleNumber] ?? [];

    _loadProgress();
  }

  Future<void> _loadProgress() async {
    final prefs = await UserPreferences.getInstance();
    final completed = <int>{};

    for (int i = 0; i < lessons.length; i++) {
      final number = (i + 1).toString().padLeft(2, '0');
      final key = 'module_${moduleCode}_lesson_${number}_completed';

      if (prefs.getBool(key) ?? false) {
        completed.add(i);
      }
    }

    final approved = await GamificationService.isBossApproved(
      widget.moduleNumber,
    );

    if (!mounted) return;

    setState(() {
      completedLessons = completed;
      bossApproved = approved;
    });
  }

  Future<void> _completeLesson(int index) async {
    final prefs = await UserPreferences.getInstance();
    final number = (index + 1).toString().padLeft(2, '0');
    final key = 'module_${moduleCode}_lesson_${number}_completed';

    await prefs.setBool(key, true);

    if (!mounted) return;

    setState(() {
      completedLessons.add(index);
      activeLesson = null;
      selectedAnswer = null;
      showResult = false;
    });
  }

  Future<void> _openBossQuiz() async {
    if (completedLessons.length != lessons.length || bossQuestions.isEmpty) {
      return;
    }

    await Navigator.push<bool>(
      context,
      MaterialPageRoute<bool>(
        builder: (_) => BossQuizScreen(
          moduleNumber: widget.moduleNumber,
          moduleTitle: widget.moduleTitle,
          questions: bossQuestions,
        ),
      ),
    );

    await _loadProgress();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AuvixTheme.background,
      appBar: AppBar(
        backgroundColor: AuvixTheme.surface,
        foregroundColor: AuvixTheme.text,
        title: Text('Módulo $moduleCode'),
        leading: activeLesson == null
            ? null
            : IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () {
                  setState(() {
                    activeLesson = null;
                    selectedAnswer = null;
                    showResult = false;
                  });
                },
              ),
      ),
      body: SafeArea(top: false, child: lessons.isEmpty
          ? const Center(
              child: Text(
                'Conteúdo deste módulo ainda não disponível.',
                style: TextStyle(color: AuvixTheme.text),
              ),
            )
          : activeLesson == null
          ? _buildLessonList()
          : _buildLessonDetail(activeLesson!)),
    );
  }

  Widget _buildLessonList() {
    final progress = completedLessons.length / lessons.length;

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          widget.moduleTitle,
          style: const TextStyle(
            color: AuvixTheme.text,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          moduleDescription,
          style: const TextStyle(color: AuvixTheme.muted, fontSize: 15),
        ),
        const SizedBox(height: 20),
        LinearProgressIndicator(
          value: progress,
          backgroundColor: AuvixTheme.surface2,
          valueColor: const AlwaysStoppedAnimation<Color>(AuvixTheme.accent),
        ),
        const SizedBox(height: 8),
        Text(
          '${completedLessons.length} de ${lessons.length} aulas concluídas',
          style: const TextStyle(color: AuvixTheme.muted),
        ),
        const SizedBox(height: 20),
        ...List.generate(lessons.length, (index) {
          final lesson = lessons[index];
          final completed = completedLessons.contains(index);

          return Card(
            color: AuvixTheme.surface,
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: completed
                    ? AuvixTheme.accent
                    : AuvixTheme.surface2,
                child: Icon(
                  completed ? Icons.check : Icons.menu_book,
                  color: completed ? AuvixTheme.text : AuvixTheme.accent,
                ),
              ),
              title: Text(
                lesson.title,
                style: const TextStyle(
                  color: AuvixTheme.text,
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(
                '${lesson.duration} • ${completed ? 'Concluída' : 'Aula'}',
                style: const TextStyle(color: AuvixTheme.muted),
              ),
              trailing: const Icon(
                Icons.chevron_right,
                color: AuvixTheme.accent,
              ),
              onTap: () {
                setState(() {
                  activeLesson = index;
                  selectedAnswer = null;
                  showResult = false;
                });
              },
            ),
          );
        }),
        const SizedBox(height: 12),
        const Text(
          'Conteúdo educacional. Não constitui recomendação de compra ou venda de ativos.',
          textAlign: TextAlign.center,
          style: TextStyle(color: AuvixTheme.muted, fontSize: 12),
        ),
        if (completedLessons.length == lessons.length) ...[
          const SizedBox(height: 12),
          _buildBossCard(),
        ],
      ],
    );
  }

  Widget _buildBossCard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AuvixTheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: bossApproved ? AuvixTheme.accent : const Color(0xFFFFC857),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Image.asset(
                bossApproved
                    ? 'assets/gamification/achievement_medal.png'
                    : 'assets/gamification/achievement_shield.png',
                width: 48,
                height: 48,
                fit: BoxFit.contain,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      bossApproved
                          ? 'CHEFÃO APROVADO'
                          : 'DESAFIO FINAL DO MÓDULO',
                      style: const TextStyle(
                        color: AuvixTheme.text,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      bossApproved
                          ? 'Você conquistou a aprovação deste módulo.'
                          : 'Conclua o desafio e alcance pelo menos 70% para avançar.',
                      style: const TextStyle(
                        color: AuvixTheme.muted,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (!bossApproved) ...[
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: bossQuestions.isEmpty ? null : _openBossQuiz,
                icon: const Icon(Icons.workspace_premium_rounded),
                label: const Text('Enfrentar chefão'),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildLessonDetail(int index) {
    final lesson = lessons[index];
    final isCorrect = selectedAnswer == lesson.correct;

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          lesson.title,
          style: const TextStyle(
            color: AuvixTheme.text,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Leitura • ${lesson.duration}',
          style: const TextStyle(color: AuvixTheme.muted),
        ),
        const SizedBox(height: 20),
        ...lesson.sections.map(
          (section) => Padding(
            padding: const EdgeInsets.only(bottom: 22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  (section['heading'] ?? section['title'] ?? ''),
                  style: const TextStyle(
                    color: AuvixTheme.accent,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  section['body']!,
                  style: const TextStyle(
                    color: AuvixTheme.text,
                    fontSize: 16,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ),
        const Divider(color: AuvixTheme.surface2),
        const SizedBox(height: 16),
        const Text(
          'Teste seus conhecimentos',
          style: TextStyle(
            color: AuvixTheme.text,
            fontSize: 21,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          lesson.question,
          style: const TextStyle(color: AuvixTheme.text, fontSize: 16),
        ),
        const SizedBox(height: 12),
        ...List.generate(lesson.answers.length, (answerIndex) {
          final isSelected = selectedAnswer == answerIndex;
          Color borderColor = const Color(0xFF183A4A);

          if (showResult && answerIndex == lesson.correct) {
            borderColor = AuvixTheme.accent;
          } else if (showResult && isSelected && !isCorrect) {
            borderColor = AuvixTheme.danger;
          } else if (isSelected) {
            borderColor = AuvixTheme.accent;
          }

          return Container(
            margin: const EdgeInsets.only(bottom: 9),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(13),
              border: Border.all(color: borderColor),
              color: isSelected ? AuvixTheme.surface2 : Colors.transparent,
            ),
            child: RadioListTile<int>(
              value: answerIndex,
              groupValue: selectedAnswer,
              onChanged: showResult
                  ? null
                  : (value) {
                      setState(() => selectedAnswer = value);
                    },
              activeColor: AuvixTheme.accent,
              contentPadding: const EdgeInsets.symmetric(horizontal: 8),
              title: Text(
                '${String.fromCharCode(65 + answerIndex)}. ${lesson.answers[answerIndex]}',
                style: const TextStyle(color: AuvixTheme.text),
              ),
            ),
          );
        }),
        if (showResult) ...[
          const SizedBox(height: 12),
          Text(
            isCorrect ? 'Resposta correta!' : 'Ainda não! Tente novamente.',
            style: TextStyle(
              color: isCorrect ? AuvixTheme.accent : AuvixTheme.danger,
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            lesson.explanation,
            style: const TextStyle(
              color: AuvixTheme.text,
              fontSize: 15,
              height: 1.4,
            ),
          ),
        ],
        const SizedBox(height: 20),
        if (!showResult)
          ElevatedButton(
            onPressed: selectedAnswer == null
                ? null
                : () => setState(() => showResult = true),
            child: const Text('Verificar resposta'),
          )
        else if (!isCorrect)
          ElevatedButton(
            onPressed: () {
              setState(() {
                selectedAnswer = null;
                showResult = false;
              });
            },
            child: const Text('Tentar novamente'),
          )
        else
          ElevatedButton(
            onPressed: () => _completeLesson(index),
            child: Text(
              completedLessons.contains(index)
                  ? 'Voltar às aulas'
                  : 'Concluir aula',
            ),
          ),
        const SizedBox(height: 12),
        const Text(
          'Conteúdo educacional. Não constitui recomendação de compra ou venda de ativos.',
          textAlign: TextAlign.center,
          style: TextStyle(color: AuvixTheme.muted, fontSize: 12),
        ),
      ],
    );
  }
}
