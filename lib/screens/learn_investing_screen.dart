import 'package:flutter/material.dart';

import '../services/gamification_service.dart';
import '../theme/auvix_theme.dart';
import 'lessons_screen.dart';
import 'module2_lessons_screen.dart';
import 'module3_lessons_screen.dart';
import 'module4_lessons_screen.dart';
import 'module5_lessons_screen.dart';
import 'module6_lessons_screen.dart';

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
    _JourneyModule(
      number: '06',
      title: 'Renda fixa: investindo com estratégia',
      description: 'Aprenda a comparar taxas, prazos, riscos e liquidez.',
      lessons: 6,
      asset: 'assets/gamification/achievement_growth.png',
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
          child: _LevelPanel(summary: summary),
        ),
        const Padding(
          padding: EdgeInsets.fromLTRB(20, 2, 20, 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Sua jornada de aprendizado',
                style: TextStyle(
                  color: AuvixTheme.text,
                  fontSize: 21,
                  fontWeight: FontWeight.w900,
                ),
              ),
              SizedBox(height: 5),
              Text(
                'Siga o caminho, conclua os módulos e evolua no seu conhecimento.',
                style: TextStyle(
                  color: AuvixTheme.muted,
                  fontSize: 12,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: _JourneyMap(summary: summary, onRefresh: onRefresh),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
          child: _AchievementsPanel(summary: summary),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(
            20,
            2,
            20,
            MediaQuery.of(context).padding.bottom + 5,
          ),
          child: const Text(
            'Conteúdo educacional. Não constitui recomendação de compra ou venda de ativos.',
            textAlign: TextAlign.center,
            style: TextStyle(color: AuvixTheme.muted, fontSize: 9, height: 1.3),
          ),
        ),
      ],
    );
  }
}

class _LevelPanel extends StatelessWidget {
  final GamificationSummary summary;

  const _LevelPanel({required this.summary});

  @override
  Widget build(BuildContext context) {
    final levelProgress = summary.levelProgress.clamp(0.0, 1.0).toDouble();
    final journeyProgress = summary.totalLessons == 0
        ? 0.0
        : (summary.completedLessons / summary.totalLessons)
              .clamp(0.0, 1.0)
              .toDouble();

    return Container(
      padding: const EdgeInsets.fromLTRB(13, 11, 13, 11),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF103847), Color(0xFF071923)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(19),
        border: Border.all(color: const Color(0xFF167C78)),
        boxShadow: [
          BoxShadow(color: AuvixTheme.accent.withOpacity(0.08), blurRadius: 14),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF126D69), Color(0xFF092A39)],
                  ),
                  borderRadius: BorderRadius.circular(13),
                  border: Border.all(color: AuvixTheme.accent),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'NÍVEL',
                      style: TextStyle(
                        color: AuvixTheme.accent,
                        fontSize: 8,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    Text(
                      '${summary.level}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 23,
                        height: 1.05,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${summary.xp} XP',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 21,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    Text(
                      '${summary.xpInLevel} / ${summary.xpForNextLevel} XP para o próximo nível',
                      style: const TextStyle(
                        color: AuvixTheme.muted,
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                '${(levelProgress * 100).round()}%',
                style: const TextStyle(
                  color: AuvixTheme.accent,
                  fontSize: 13,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
          const SizedBox(height: 7),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: levelProgress,
              minHeight: 5,
              backgroundColor: const Color(0xFF173744),
              valueColor: const AlwaysStoppedAnimation(AuvixTheme.accent),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _MiniStat(
                  icon: Icons.menu_book_rounded,
                  value: '${summary.completedLessons}/${summary.totalLessons}',
                  label: 'Aulas',
                ),
              ),
              Container(width: 1, height: 29, color: const Color(0xFF20505A)),
              Expanded(
                child: _MiniStat(
                  icon: Icons.layers_rounded,
                  value:
                      '${summary.completedModules}/${GamificationService.moduleLessonCounts.length}',
                  label: 'Módulos',
                ),
              ),
              Container(width: 1, height: 29, color: const Color(0xFF20505A)),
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
          const SizedBox(height: 9),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'EVOLUÇÃO DA JORNADA',
                style: TextStyle(
                  color: AuvixTheme.accent,
                  fontSize: 9,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 0.7,
                ),
              ),
              Text(
                '${(journeyProgress * 100).round()}%',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
          const SizedBox(height: 5),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: journeyProgress,
              minHeight: 5,
              backgroundColor: const Color(0xFF173744),
              valueColor: const AlwaysStoppedAnimation(AuvixTheme.accent),
            ),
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
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 14),
            const SizedBox(width: 4),
            Flexible(
              child: Text(
                value,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(color: AuvixTheme.muted, fontSize: 9),
        ),
      ],
    );
  }
}

class _JourneyMap extends StatelessWidget {
  final GamificationSummary summary;
  final VoidCallback onRefresh;

  const _JourneyMap({required this.summary, required this.onRefresh});

  static const double _moduleSpacing = 154;
  static const int _futureModules = 9;

  Future<bool> _firstPhaseCompleted() async {
    for (var module = 1; module <= 6; module++) {
      final requiredLessons =
          GamificationService.moduleLessonCounts[module] ?? 0;
      final completed = summary.completedLessonsByModule[module] ?? 0;

      if (requiredLessons == 0 || completed < requiredLessons) return false;
      if (!await GamificationService.isBossApproved(module)) return false;
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final modules = LearnInvestingScreen.modules;
    final mapHeight =
        modules.length * _moduleSpacing + 260 + _futureModules * 126.0;

    return FutureBuilder<bool>(
      future: _firstPhaseCompleted(),
      builder: (context, phaseSnapshot) {
        final phaseCompleted = phaseSnapshot.data ?? false;

        return SizedBox(
          height: mapHeight,
          width: double.infinity,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.maxWidth;
              final centers = <Offset>[];

              // Fase 2: nós futuros, acima da recompensa.
              for (var i = 0; i < _futureModules; i++) {
                final x = i.isEven ? width * 0.70 : width * 0.30;
                final y = 55.0 + (_futureModules - 1 - i) * 126.0;
                centers.add(Offset(x, y));
              }

              final rewardY = 55.0 + _futureModules * 126.0 + 28;
              final firstModuleY = rewardY + 190;

              // Módulos 05 até 01: a jornada sobe em serpente.
              for (var i = 0; i < modules.length; i++) {
                final x = i.isEven ? width * 0.30 : width * 0.70;
                final y =
                    firstModuleY + (modules.length - 1 - i) * _moduleSpacing;
                centers.add(Offset(x, y));
              }

              return Stack(
                clipBehavior: Clip.none,
                children: [
                  Positioned.fill(
                    child: CustomPaint(
                      painter: _NeonJourneyPainter(
                        centers: centers,
                        rewardY: rewardY,
                        phaseCompleted: phaseCompleted,
                      ),
                    ),
                  ),

                  for (var i = 0; i < _futureModules; i++)
                    Positioned(
                      left: centers[i].dx - 28,
                      top: centers[i].dy - 28,
                      child: _FutureJourneyNode(
                        number: i + 7,
                        unlocked: phaseCompleted,
                      ),
                    ),

                  Positioned(
                    left: 12,
                    right: 12,
                    top: rewardY - 48,
                    height: 105,
                    child: _AmbuxGoldReward(unlocked: phaseCompleted),
                  ),

                  for (var i = 0; i < modules.length; i++)
                    Positioned(
                      left: centers[_futureModules + i].dx - 76,
                      top: centers[_futureModules + i].dy - 76,
                      width: 152,
                      height: 152,
                      child: FutureBuilder<bool>(
                        future: GamificationService.isModuleUnlocked(
                          int.parse(modules[i].number),
                        ),
                        builder: (context, unlockSnapshot) {
                          final module = modules[i];
                          final moduleNumber = int.parse(module.number);
                          final completed =
                              summary.completedLessonsByModule[moduleNumber] ??
                              0;

                          return FutureBuilder<bool>(
                            future: GamificationService.isBossApproved(
                              moduleNumber,
                            ),
                            builder: (context, bossSnapshot) {
                              return _JourneyNode(
                                module: module,
                                completed: completed,
                                isComplete:
                                    completed >= module.lessons &&
                                    (bossSnapshot.data ?? false),
                                isStarted: completed > 0,
                                isUnlocked: unlockSnapshot.data ?? false,
                                cardOnLeft:
                                    centers[_futureModules + i].dx > width / 2,
                                onRefresh: onRefresh,
                              );
                            },
                          );
                        },
                      ),
                    ),
                ],
              );
            },
          ),
        );
      },
    );
  }
}

class _NeonJourneyPainter extends CustomPainter {
  final List<Offset> centers;
  final double rewardY;
  final bool phaseCompleted;

  const _NeonJourneyPainter({
    required this.centers,
    required this.rewardY,
    required this.phaseCompleted,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (centers.length <
        _JourneyMap._futureModules + LearnInvestingScreen.modules.length)
      return;

    void connect(Path path, Offset a, Offset b) {
      final middleY = (a.dy + b.dy) / 2;
      path.cubicTo(a.dx, middleY, b.dx, middleY, b.dx, b.dy);
    }

    final rewardCenter = Offset(size.width / 2, rewardY + 4.5);

    // Linha contínua: Módulos 01 a 05 e recompensa da primeira fase.
    final firstModuleIndex = _JourneyMap._futureModules;
    final lastModuleIndex =
        firstModuleIndex + LearnInvestingScreen.modules.length - 1;
    final solidPath = Path()
      ..moveTo(centers[firstModuleIndex].dx, centers[firstModuleIndex].dy);

    for (var i = firstModuleIndex + 1; i <= lastModuleIndex; i++) {
      connect(solidPath, centers[i - 1], centers[i]);
    }
    connect(solidPath, centers[lastModuleIndex], rewardCenter);

    final glow = Paint()
      ..color = const Color(0xFF19E6B0).withOpacity(0.20)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 13
      ..strokeCap = StrokeCap.round
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 9);
    canvas.drawPath(solidPath, glow);

    final neon = Paint()
      ..color = const Color(0xFF19E6B0)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;
    canvas.drawPath(solidPath, neon);

    // Linha tracejada: recompensa, Módulo 06 e módulos futuros.
    final dashed = Paint()
      ..color = phaseCompleted
          ? const Color(0xFF19E6B0)
          : const Color(0xFF397D83)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round;

    final futurePath = Path()..moveTo(rewardCenter.dx, rewardCenter.dy);
    connect(futurePath, rewardCenter, centers[0]);

    for (var i = 1; i < _JourneyMap._futureModules; i++) {
      connect(futurePath, centers[i - 1], centers[i]);
    }

    for (final metric in futurePath.computeMetrics()) {
      var distance = 0.0;
      while (distance < metric.length) {
        final length = (distance + 9).clamp(0.0, metric.length);
        canvas.drawPath(metric.extractPath(distance, length), dashed);
        distance += 16;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _NeonJourneyPainter oldDelegate) =>
      oldDelegate.centers != centers ||
      oldDelegate.rewardY != rewardY ||
      oldDelegate.phaseCompleted != phaseCompleted;
}

class _FutureJourneyNode extends StatelessWidget {
  final int number;
  final bool unlocked;

  const _FutureJourneyNode({required this.number, required this.unlocked});

  @override
  Widget build(BuildContext context) {
    final color = unlocked ? const Color(0xFF19E6B0) : const Color(0xFF47717D);

    return Container(
      width: 56,
      height: 56,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: const Color(0xFF0A202B),
        border: Border.all(color: color, width: 2),
        boxShadow: [BoxShadow(color: color.withOpacity(0.35), blurRadius: 15)],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Text(
            number.toString().padLeft(2, '0'),
            style: TextStyle(
              color: color.withOpacity(0.65),
              fontWeight: FontWeight.w900,
              fontSize: 13,
            ),
          ),
          Icon(
            unlocked ? Icons.lock_open_rounded : Icons.lock_rounded,
            color: color,
            size: 22,
          ),
        ],
      ),
    );
  }
}

class _AmbuxGoldReward extends StatelessWidget {
  final bool unlocked;

  const _AmbuxGoldReward({required this.unlocked});

  @override
  Widget build(BuildContext context) {
    const gold = Color(0xFFFFC857);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: const LinearGradient(
          colors: [Color(0xFF493313), Color(0xFF171D24), Color(0xFF493313)],
        ),
        border: Border.all(color: gold.withOpacity(0.85)),
        boxShadow: [BoxShadow(color: gold.withOpacity(0.18), blurRadius: 18)],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.monetization_on_rounded, color: gold, size: 34),
          const SizedBox(width: 10),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'RECOMPENSA AMBUX',
                style: TextStyle(
                  color: gold,
                  fontSize: 12,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1,
                ),
              ),
              Text(
                unlocked
                    ? 'Primeira fase concluída'
                    : 'Conclua os 5 módulos e chefões',
                style: const TextStyle(color: Colors.white70, fontSize: 10),
              ),
            ],
          ),
          const SizedBox(width: 10),
          Container(
            width: 48,
            height: 34,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFFFE79A), Color(0xFFB87916)],
              ),
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: const Color(0xFFFFF0B5)),
            ),
            alignment: Alignment.center,
            child: const Text(
              'AMBUX',
              style: TextStyle(
                color: Color(0xFF51320A),
                fontSize: 8,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
        ],
      ),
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
      case '06':
        page = const Module6LessonsScreen();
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
    final color = !isUnlocked
        ? const Color(0xFF526773)
        : isComplete
        ? const Color(0xFFFFC857)
        : isStarted
        ? const Color(0xFF55BFFF)
        : const Color(0xFF19E6B0);

    return InkWell(
      borderRadius: BorderRadius.circular(70),
      onTap: isUnlocked ? () => _openModule(context) : null,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 66,
            height: 66,
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF092330),
              border: Border.all(color: color, width: 2.5),
              boxShadow: [
                BoxShadow(color: color.withOpacity(0.65), blurRadius: 20),
                const BoxShadow(
                  color: Colors.black87,
                  blurRadius: 8,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Opacity(
                  opacity: isUnlocked ? 1 : 0.25,
                  child: Image.asset(
                    module.asset,
                    fit: BoxFit.contain,
                    errorBuilder: (_, __, ___) =>
                        Icon(Icons.school_rounded, color: color, size: 38),
                  ),
                ),
                if (!isUnlocked)
                  const Icon(
                    Icons.lock_rounded,
                    color: Colors.white70,
                    size: 23,
                  ),
              ],
            ),
          ),
          const SizedBox(height: 5),
          Container(
            width: 142,
            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 5),
            decoration: BoxDecoration(
              color: const Color(0xF0091D2A),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: color.withOpacity(0.85)),
            ),
            child: Column(
              children: [
                Text(
                  'MÓDULO ${module.number}',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: color,
                    fontSize: 9,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                Text(
                  module.title,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 9,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  '$completed/${module.lessons} aulas',
                  style: const TextStyle(color: Color(0xFFB5CBD4), fontSize: 8),
                ),
              ],
            ),
          ),
        ],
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
      height: 36,
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF103847), Color(0xFF091D28)],
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AuvixTheme.accent.withOpacity(0.55)),
      ),
      child: Row(
        children: [
          Image.asset(
            'assets/gamification/achievement_medal.png',
            width: 25,
            height: 25,
            fit: BoxFit.contain,
          ),
          const SizedBox(width: 7),
          const Text(
            'Conquistas',
            style: TextStyle(
              color: AuvixTheme.text,
              fontSize: 12,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(width: 6),
          Text(
            '${summary.badges.length}',
            style: const TextStyle(
              color: AuvixTheme.accent,
              fontSize: 11,
              fontWeight: FontWeight.w900,
            ),
          ),
          const Spacer(),
          const Icon(
            Icons.chevron_right_rounded,
            color: AuvixTheme.accent,
            size: 19,
          ),
        ],
      ),
    );
  }
}
