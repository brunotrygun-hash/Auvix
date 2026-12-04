import 'package:flutter/material.dart';

import '../services/gamification_service.dart';
import '../theme/auvix_theme.dart';
import 'lessons_screen.dart';
import 'module2_lessons_screen.dart';
import 'module3_lessons_screen.dart';
import 'module4_lessons_screen.dart';
import 'module5_lessons_screen.dart';

class LearnInvestingScreen extends StatelessWidget {
  const LearnInvestingScreen({super.key});

  static const List<_JourneyModule> modules = [
    _JourneyModule(
      number: '01',
      title: 'Fundamentos dos investimentos',
      description: 'Entenda como o dinheiro pode trabalhar para você.',
      lessons: 5,
      asset: 'assets/gamification/achievement_star.png',
    ),
    _JourneyModule(
      number: '02',
      title: 'Conhecendo a Bolsa de Valores',
      description: 'Descubra como funciona o mercado de ações.',
      lessons: 5,
      asset: 'assets/gamification/achievement_growth.png',
    ),
    _JourneyModule(
      number: '03',
      title: 'Ações, FIIs e ETFs',
      description: 'Conheça os principais tipos de investimentos.',
      lessons: 6,
      asset: 'assets/gamification/achievement_book.png',
    ),
    _JourneyModule(
      number: '04',
      title: 'Riscos e diversificação',
      description: 'Aprenda sobre riscos e distribuição de recursos.',
      lessons: 4,
      asset: 'assets/gamification/achievement_shield.png',
    ),
    _JourneyModule(
      number: '05',
      title: 'Como analisar seus investimentos',
      description: 'Conheça indicadores e acompanhe resultados.',
      lessons: 5,
      asset: 'assets/gamification/achievement_trophy.png',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AuvixTheme.background,
      appBar: AppBar(
        backgroundColor: AuvixTheme.background,
        foregroundColor: AuvixTheme.text,
        title: const Text(
          'Jornada do Investidor',
          style: TextStyle(fontWeight: FontWeight.w900),
        ),
      ),
      body: FutureBuilder<GamificationSummary>(
        future: GamificationService.load(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: AuvixTheme.accent),
            );
          }

          if (snapshot.hasError || !snapshot.hasData) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.cloud_off_rounded,
                      color: AuvixTheme.muted,
                      size: 42,
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Não foi possível carregar seu progresso.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: AuvixTheme.text),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: () => Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const LearnInvestingScreen(),
                        ),
                      ),
                      child: const Text('Tentar novamente'),
                    ),
                  ],
                ),
              ),
            );
          }

          return _JourneyContent(summary: snapshot.data!);
        },
      ),
    );
  }
}

class _JourneyModule {
  final String number;
  final String title;
  final String description;
  final int lessons;
  final String asset;

  const _JourneyModule({
    required this.number,
    required this.title,
    required this.description,
    required this.lessons,
    required this.asset,
  });
}

class _JourneyContent extends StatelessWidget {
  final GamificationSummary summary;

  const _JourneyContent({required this.summary});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
      children: [
        _LevelPanel(summary: summary),
        const SizedBox(height: 28),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 4),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Sua jornada de aprendizado',
                style: TextStyle(
                  color: AuvixTheme.text,
                  fontSize: 23,
                  fontWeight: FontWeight.w900,
                ),
              ),
              SizedBox(height: 7),
              Text(
                'Siga o caminho, conclua os módulos e evolua no seu conhecimento.',
                style: TextStyle(
                  color: AuvixTheme.muted,
                  fontSize: 13,
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        _JourneyProgress(summary: summary),
        const SizedBox(height: 14),
        _JourneyMap(summary: summary),
        const SizedBox(height: 20),
        _AchievementsPanel(summary: summary),
        const SizedBox(height: 22),
        const Text(
          'Conteúdo educacional. Não constitui recomendação de compra ou venda de ativos.',
          textAlign: TextAlign.center,
          style: TextStyle(color: AuvixTheme.muted, fontSize: 11, height: 1.5),
        ),
      ],
    );
  }
}

class _JourneyProgress extends StatelessWidget {
  final GamificationSummary summary;

  const _JourneyProgress({required this.summary});

  @override
  Widget build(BuildContext context) {
    final progress = summary.totalLessons == 0
        ? 0.0
        : (summary.completedLessons / summary.totalLessons)
              .clamp(0.0, 1.0)
              .toDouble();

    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFF0B202C),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFF167C78)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'EVOLUÇÃO DA JORNADA',
                style: TextStyle(
                  color: AuvixTheme.accent,
                  fontSize: 11,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1,
                ),
              ),
              Text(
                '${(progress * 100).round()}%',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
          const SizedBox(height: 7),
          Text(
            '${summary.completedLessons} de ${summary.totalLessons} aulas concluídas',
            style: const TextStyle(color: AuvixTheme.muted, fontSize: 12),
          ),
          const SizedBox(height: 11),
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 9,
              backgroundColor: const Color(0xFF173744),
              valueColor: const AlwaysStoppedAnimation(AuvixTheme.accent),
            ),
          ),
        ],
      ),
    );
  }
}

class _LevelPanel extends StatelessWidget {
  final GamificationSummary summary;

  const _LevelPanel({required this.summary});

  @override
  Widget build(BuildContext context) {
    final progress = summary.levelProgress.clamp(0.0, 1.0).toDouble();

    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF103847), Color(0xFF071923)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFF167C78), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: AuvixTheme.accent.withOpacity(0.10),
            blurRadius: 22,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 82,
                height: 94,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF126D69), Color(0xFF092A39)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: AuvixTheme.accent.withOpacity(0.8),
                    width: 1.5,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AuvixTheme.accent.withOpacity(0.22),
                      blurRadius: 18,
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'NÍVEL',
                      style: TextStyle(
                        color: AuvixTheme.accent,
                        fontSize: 11,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1.5,
                      ),
                    ),
                    Text(
                      '${summary.level}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 39,
                        height: 1.1,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${summary.xp} XP',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 27,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      '${summary.xpInLevel} / ${summary.xpForNextLevel} XP',
                      style: const TextStyle(
                        color: AuvixTheme.muted,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 11),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: LinearProgressIndicator(
                        value: progress,
                        minHeight: 11,
                        backgroundColor: const Color(0xFF173744),
                        valueColor: const AlwaysStoppedAnimation(
                          AuvixTheme.accent,
                        ),
                      ),
                    ),
                    const SizedBox(height: 7),
                    Text(
                      '${(progress * 100).round()}% para o próximo nível',
                      style: const TextStyle(
                        color: AuvixTheme.accent,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Container(height: 1, color: const Color(0xFF20505A)),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: _MiniStat(
                  icon: Icons.menu_book_rounded,
                  value: '${summary.completedLessons}/${summary.totalLessons}',
                  label: 'Aulas',
                ),
              ),
              Container(width: 1, height: 38, color: const Color(0xFF20505A)),
              Expanded(
                child: _MiniStat(
                  icon: Icons.layers_rounded,
                  value:
                      '${summary.completedModules}/${GamificationService.moduleLessonCounts.length}',
                  label: 'Módulos',
                ),
              ),
              Container(width: 1, height: 38, color: const Color(0xFF20505A)),
              Expanded(
                child: _MiniStat(
                  icon: Icons.emoji_events_rounded,
                  value: '${summary.badges.length}',
                  label: 'Conquistas',
                  gold: true,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MiniStat extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  final bool gold;

  const _MiniStat({
    required this.icon,
    required this.value,
    required this.label,
    this.gold = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = gold ? const Color(0xFFFFC857) : AuvixTheme.accent;

    return Column(
      children: [
        Icon(icon, color: color, size: 22),
        const SizedBox(height: 5),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 17,
            fontWeight: FontWeight.w900,
          ),
        ),
        Text(
          label,
          style: const TextStyle(color: AuvixTheme.muted, fontSize: 11),
        ),
      ],
    );
  }
}

class _JourneyMap extends StatelessWidget {
  final GamificationSummary summary;

  const _JourneyMap({required this.summary});

  @override
  Widget build(BuildContext context) {
    final completedByModule = summary.completedLessonsByModule;

    return SizedBox(
      height: 5 * 174.0,
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Stack(
            children: [
              Positioned.fill(child: CustomPaint(painter: _PathPainter())),
              ...List.generate(LearnInvestingScreen.modules.length, (index) {
                final module = LearnInvestingScreen.modules[index];
                final completed = completedByModule[index + 1] ?? 0;
                final isComplete = completed == module.lessons;
                final isStarted = completed > 0;
                final right = index.isEven;

                return Positioned(
                  top: index * 174.0 + 12,
                  left: right ? constraints.maxWidth * 0.43 : 0,
                  right: right ? 0 : constraints.maxWidth * 0.43,
                  height: 148,
                  child: _JourneyNode(
                    module: module,
                    completed: completed,
                    isComplete: isComplete,
                    isStarted: isStarted,
                    alignRight: right,
                  ),
                );
              }),
            ],
          );
        },
      ),
    );
  }
}

class _JourneyNode extends StatelessWidget {
  final _JourneyModule module;
  final int completed;
  final bool isComplete;
  final bool isStarted;
  final bool alignRight;

  const _JourneyNode({
    required this.module,
    required this.completed,
    required this.isComplete,
    required this.isStarted,
    required this.alignRight,
  });

  void _openModule(BuildContext context) {
    final Widget page;
    switch (module.number) {
      case '02':
        page = const Module2LessonsScreen();
        break;
      case '03':
        page = const Module3LessonsScreen();
        break;
      case '04':
        page = const Module4LessonsScreen();
        break;
      case '05':
        page = const Module5LessonsScreen();
        break;
      default:
        page = LessonsScreen(
          moduleNumber: module.number,
          moduleTitle: module.title,
        );
    }

    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    final statusColor = isComplete
        ? AuvixTheme.accent
        : isStarted
        ? const Color(0xFF55BFFF)
        : const Color(0xFF6E8792);

    final platform = Container(
      width: 94,
      height: 94,
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isComplete
              ? const [Color(0xFF155C58), Color(0xFF0A2631)]
              : const [Color(0xFF24485A), Color(0xFF0B202C)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(27),
        border: Border.all(color: statusColor.withOpacity(0.9), width: 1.6),
        boxShadow: [
          BoxShadow(
            color: statusColor.withOpacity(0.20),
            blurRadius: 18,
            spreadRadius: 1,
          ),
          const BoxShadow(
            color: Colors.black54,
            blurRadius: 12,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Image.asset(
        module.asset,
        fit: BoxFit.contain,
        errorBuilder: (_, __, ___) =>
            Icon(Icons.school_rounded, color: statusColor, size: 48),
      ),
    );

    final details = Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: alignRight
            ? CrossAxisAlignment.start
            : CrossAxisAlignment.end,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: const Color(0xFF0A2933),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: AuvixTheme.accent.withOpacity(0.8)),
            ),
            child: Text(
              'MÓDULO ${module.number}',
              style: const TextStyle(
                color: AuvixTheme.accent,
                fontSize: 10,
                fontWeight: FontWeight.w900,
                letterSpacing: 0.8,
              ),
            ),
          ),
          const SizedBox(height: 7),
          Text(
            module.title,
            textAlign: alignRight ? TextAlign.left : TextAlign.right,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: AuvixTheme.text,
              fontSize: 13,
              height: 1.2,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            '$completed/${module.lessons} aulas concluídas',
            textAlign: alignRight ? TextAlign.left : TextAlign.right,
            style: const TextStyle(
              color: AuvixTheme.muted,
              fontSize: 10,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () => _openModule(context),
        child: Row(
          textDirection: alignRight ? TextDirection.ltr : TextDirection.rtl,
          children: [platform, const SizedBox(width: 10), details],
        ),
      ),
    );
  }
}

class _PathPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final points = <Offset>[];

    for (var i = 0; i < 5; i++) {
      points.add(
        Offset(
          i.isEven ? size.width * 0.77 : size.width * 0.23,
          i * 174.0 + 86,
        ),
      );
    }

    final glowPaint = Paint()
      ..color = AuvixTheme.accent.withOpacity(0.18)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 17
      ..strokeCap = StrokeCap.round
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10);

    final linePaint = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xFF19E6B0), Color(0xFF42BFFF)],
      ).createShader(Offset.zero & size)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;

    final path = Path()..moveTo(points.first.dx, points.first.dy);

    for (var i = 0; i < points.length - 1; i++) {
      final a = points[i];
      final b = points[i + 1];
      final middleY = (a.dy + b.dy) / 2;
      path.cubicTo(a.dx, middleY, b.dx, middleY, b.dx, b.dy);
    }

    canvas.drawPath(path, glowPaint);
    canvas.drawPath(path, linePaint);

    for (var i = 0; i < points.length - 1; i++) {
      final a = points[i];
      final b = points[i + 1];
      final dot = Offset((a.dx + b.dx) / 2, (a.dy + b.dy) / 2);

      canvas.drawCircle(
        dot,
        8,
        Paint()..color = AuvixTheme.accent.withOpacity(0.18),
      );
      canvas.drawCircle(dot, 4.5, Paint()..color = AuvixTheme.accent);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _AchievementsPanel extends StatelessWidget {
  final GamificationSummary summary;

  const _AchievementsPanel({required this.summary});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF103847), Color(0xFF091D28)],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AuvixTheme.accent.withOpacity(0.65)),
      ),
      child: Row(
        children: [
          Image.asset(
            'assets/gamification/achievement_medal.png',
            width: 52,
            height: 52,
            fit: BoxFit.contain,
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Suas conquistas',
                  style: TextStyle(
                    color: AuvixTheme.text,
                    fontSize: 16,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${summary.badges.length} conquistas desbloqueadas. Continue avançando!',
                  style: const TextStyle(
                    color: AuvixTheme.muted,
                    fontSize: 12,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          const Icon(
            Icons.chevron_right_rounded,
            color: AuvixTheme.accent,
            size: 28,
          ),
        ],
      ),
    );
  }
}
