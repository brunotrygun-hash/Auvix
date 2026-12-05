import 'package:flutter/material.dart';

import '../services/gamification_service.dart';
import '../theme/auvix_theme.dart';
import 'lessons_screen.dart';
import 'module2_lessons_screen.dart';
import 'module3_lessons_screen.dart';
import 'module4_lessons_screen.dart';
import 'module5_lessons_screen.dart';

class LearnInvestingScreen extends StatefulWidget {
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
  State<LearnInvestingScreen> createState() => _LearnInvestingScreenState();
}

class _LearnInvestingScreenState extends State<LearnInvestingScreen> {
  late Future<GamificationSummary> _summaryFuture;

  @override
  void initState() {
    super.initState();
    _summaryFuture = GamificationService.load();
  }

  void _refreshProgress() {
    if (!mounted) return;
    setState(() {
      _summaryFuture = GamificationService.load();
    });
  }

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
        future: _summaryFuture,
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
                      onPressed: _refreshProgress,
                      child: const Text('Tentar novamente'),
                    ),
                  ],
                ),
              ),
            );
          }

          return _JourneyContent(
            summary: snapshot.data!,
            onRefresh: _refreshProgress,
          );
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
  final VoidCallback onRefresh;

  const _JourneyContent({required this.summary, required this.onRefresh});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.fromLTRB(
        16,
        8,
        16,
        MediaQuery.of(context).padding.bottom + 48,
      ),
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
        _JourneyMap(summary: summary, onRefresh: onRefresh),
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
  final VoidCallback onRefresh;

  const _JourneyMap({required this.summary, required this.onRefresh});

  static const List<Offset> _platformPositions = [
    Offset(0.75, 0.27),
    Offset(0.47, 0.36),
    Offset(0.30, 0.46),
    Offset(0.63, 0.57),
    Offset(0.40, 0.76),
  ];

  @override
  Widget build(BuildContext context) {
    final completedByModule = summary.completedLessonsByModule;

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final height = width * (1671 / 941);
        final modules = LearnInvestingScreen.modules;

        return SizedBox(
          width: width,
          height: height,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned.fill(
                child: Image.asset(
                  'assets/images/jornada_background_vertical.png',
                  fit: BoxFit.fill,
                  errorBuilder: (_, __, ___) =>
                      Container(color: const Color(0xFF071923)),
                ),
              ),
              ...List.generate(modules.length, (index) {
                final module = modules[index];
                final completed =
                    completedByModule[int.tryParse(module.number) ??
                        (index + 1)] ??
                    0;
                final isComplete = completed >= module.lessons;
                final isStarted = completed > 0;

                final position = index < _platformPositions.length
                    ? _platformPositions[index]
                    : Offset(
                        index.isEven ? 0.30 : 0.70,
                        0.82 + ((index - 5) * 0.13),
                      );

                const nodeWidth = 190.0;

                final cardOnLeft = position.dx > 0.5;

                final left = position.dx * width - (cardOnLeft ? 146.0 : 28.0);

                return Positioned(
                  key: ValueKey('journey_${module.number}'),
                  left: left,
                  top: position.dy * height - 28,
                  width: nodeWidth,
                  height: 60,
                  child: FutureBuilder<bool>(
                    future: GamificationService.isModuleUnlocked(index + 1),
                    builder: (context, unlockSnapshot) {
                      return _JourneyNode(
                        module: module,
                        completed: completed,
                        isComplete: isComplete,
                        isStarted: isStarted,
                        isUnlocked: unlockSnapshot.data ?? false,
                        cardOnLeft: cardOnLeft,
                        onRefresh: onRefresh,
                      );
                    },
                  ),
                );
              }),
            ],
          ),
        );
      },
    );
  }
}

class _JourneyNode extends StatelessWidget {
  final _JourneyModule module;
  final int completed;
  final bool isComplete;
  final bool isStarted;
  final bool isUnlocked;
  final bool cardOnLeft;
  final VoidCallback onRefresh;

  const _JourneyNode({
    required this.module,
    required this.completed,
    required this.isComplete,
    required this.isStarted,
    required this.isUnlocked,
    required this.cardOnLeft,
    required this.onRefresh,
  });

  Future<void> _openModule(BuildContext context) async {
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

    await Navigator.push(context, MaterialPageRoute(builder: (_) => page));
    onRefresh();
  }

  @override
  Widget build(BuildContext context) {
    final statusColor = !isUnlocked
        ? const Color(0xFF526773)
        : isComplete
        ? AuvixTheme.accent
        : isStarted
        ? const Color(0xFF55BFFF)
        : const Color(0xFF8BA7B8);

    final icon = Container(
      width: 56,
      height: 56,
      padding: const EdgeInsets.all(7),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: const Color(0xDD092330),
        border: Border.all(color: statusColor, width: 2),
        boxShadow: [
          BoxShadow(
            color: statusColor.withOpacity(0.65),
            blurRadius: 18,
            spreadRadius: 2,
          ),
          const BoxShadow(
            color: Colors.black87,
            blurRadius: 9,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Opacity(
            opacity: isUnlocked ? 1 : 0.28,
            child: Image.asset(
              module.asset,
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) =>
                  Icon(Icons.school_rounded, color: statusColor, size: 38),
            ),
          ),
          if (!isUnlocked)
            const Icon(Icons.lock_rounded, color: Color(0xFFB5CBD4), size: 25),
        ],
      ),
    );

    final card = Container(
      width: 112,
      constraints: const BoxConstraints(minHeight: 46, maxHeight: 48),
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      decoration: BoxDecoration(
        color: const Color(0xF0091D2A),
        borderRadius: BorderRadius.circular(11),
        border: Border.all(color: statusColor.withOpacity(0.9)),
        boxShadow: const [BoxShadow(color: Colors.black54, blurRadius: 8)],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'MÓDULO ${module.number}',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: statusColor,
              fontSize: 8,
              fontWeight: FontWeight.w900,
              letterSpacing: 0.4,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            module.title,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 8,
              height: 1.0,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            '$completed/${module.lessons} aulas',
            style: const TextStyle(
              color: Color(0xFFB5CBD4),
              fontSize: 7,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: isUnlocked ? () => _openModule(context) : null,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: cardOnLeft
              ? [card, const SizedBox(width: 6), icon]
              : [icon, const SizedBox(width: 6), card],
        ),
      ),
    );
  }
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
