import 'package:flutter/material.dart';

import '../services/gamification_service.dart';
import '../theme/auvix_theme.dart';
import 'lessons_screen.dart';
import 'module2_lessons_screen.dart';
import 'module3_lessons_screen.dart';
import 'module4_lessons_screen.dart';
import 'module5_lessons_screen.dart';
import 'module6_lessons_screen.dart';
import 'module_lessons_screen.dart';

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
    _JourneyModule(
      number: '07',
      title: 'Diversificação de investimentos',
      description: 'Aprenda a distribuir seus recursos e controlar riscos.',
      lessons: 6,
      asset: 'assets/gamification/achievement_shield.png',
    ),
    _JourneyModule(
      number: '08',
      title: 'Introdução à renda variável',
      description: 'Conheça ações, B3, dividendos e riscos.',
      lessons: 6,
      asset: 'assets/gamification/achievement_growth.png',
    ),
    _JourneyModule(
      number: '09',
      title: 'Fundos imobiliários (FIIs)',
      description: 'Aprenda a analisar fundos imobiliários e seus riscos.',
      lessons: 6,
      asset: 'assets/gamification/achievement_book.png',
    ),
    _JourneyModule(
      number: '10',
      title: 'Construção de patrimônio',
      description: 'Desenvolva estratégias de longo prazo para seu patrimônio.',
      lessons: 6,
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

  static const double _moduleSpacing = 126;
  static const double _rewardSpacing = 145;
  static const int _totalModules = 15;

  Future<bool> _phaseCompleted(int phase) async {
    final firstModule = ((phase - 1) * 5) + 1;

    for (var module = firstModule; module < firstModule + 5; module++) {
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
    final moduleByNumber = {
      for (final module in modules) int.parse(module.number): module,
    };

    final mapHeight =
        (_totalModules * _moduleSpacing) + (3 * _rewardSpacing) + 130;

    return FutureBuilder<List<bool>>(
      future: Future.wait([
        _phaseCompleted(1),
        _phaseCompleted(2),
        _phaseCompleted(3),
      ]),
      builder: (context, phaseSnapshot) {
        final completedPhases = phaseSnapshot.data ?? [false, false, false];

        return SizedBox(
          height: mapHeight,
          width: double.infinity,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.maxWidth;
              final moduleCenters = <int, Offset>{};
              final rewardCenters = <int, Offset>{};

              var y = 65.0;

              // Desenha de cima para baixo: Fase 3, Fase 2 e Fase 1.
              for (var phase = 3; phase >= 1; phase--) {
                rewardCenters[phase] = Offset(width / 2, y + 5);
                y += _rewardSpacing;

                final firstModule = ((phase - 1) * 5) + 1;

                for (
                  var module = firstModule + 4;
                  module >= firstModule;
                  module--
                ) {
                  final x = module.isOdd ? width * 0.30 : width * 0.70;
                  moduleCenters[module] = Offset(x, y);
                  y += _moduleSpacing;
                }
              }

              final route = <Offset>[];
              for (var module = 1; module <= _totalModules; module++) {
                route.add(moduleCenters[module]!);
                if (module % 5 == 0) {
                  route.add(rewardCenters[module ~/ 5]!);
                }
              }

              return Stack(
                clipBehavior: Clip.none,
                children: [
                  Positioned.fill(
                    child: FutureBuilder<List<bool>>(
                      future: Future.wait(
                        List.generate(_totalModules, (index) async {
                          final module = index + 1;
                          final requiredLessons =
                              GamificationService.moduleLessonCounts[module] ??
                              0;
                          final completed =
                              summary.completedLessonsByModule[module] ?? 0;
                          return requiredLessons > 0 &&
                              completed >= requiredLessons &&
                              await GamificationService.isBossApproved(module);
                        }),
                      ),
                      builder: (context, progressSnapshot) {
                        return CustomPaint(
                          painter: _NeonJourneyPainter(
                            route: route,
                            completedPhases: completedPhases,
                            completedModules: progressSnapshot.data ?? const [],
                          ),
                        );
                      },
                    ),
                  ),

                  for (var module = 7; module <= _totalModules; module++)
                    Positioned(
                      left: moduleCenters[module]!.dx - 28,
                      top: moduleCenters[module]!.dy - 28,
                      child: _FutureJourneyNode(
                        number: module,
                        unlocked: false,
                      ),
                    ),

                  for (var phase = 1; phase <= 3; phase++)
                    Positioned(
                      left: 12,
                      right: 12,
                      top: rewardCenters[phase]!.dy - 48,
                      height: 105,
                      child: _AmbuxGoldReward(
                        unlocked: completedPhases[phase - 1],
                        phase: phase,
                      ),
                    ),

                  for (
                    var moduleNumber = 1;
                    moduleNumber <= modules.length;
                    moduleNumber++
                  )
                    if (moduleByNumber.containsKey(moduleNumber))
                      Positioned(
                        left: moduleCenters[moduleNumber]!.dx - 76,
                        top: moduleCenters[moduleNumber]!.dy - 76,
                        width: 152,
                        height: 152,
                        child: FutureBuilder<bool>(
                          future: GamificationService.isModuleUnlocked(
                            moduleNumber,
                          ),
                          builder: (context, unlockSnapshot) {
                            final module = moduleByNumber[moduleNumber]!;
                            final completed =
                                summary
                                    .completedLessonsByModule[moduleNumber] ??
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
                                      moduleCenters[moduleNumber]!.dx >
                                      width / 2,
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
  final List<Offset> route;
  final List<bool> completedPhases;
  final List<bool> completedModules;

  const _NeonJourneyPainter({
    required this.route,
    required this.completedPhases,
    required this.completedModules,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (route.length != 18) return;

    final glow = Paint()
      ..color = const Color(0xFF19E6B0).withOpacity(0.16)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 12
      ..strokeCap = StrokeCap.round
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);

    final neon = Paint()
      ..color = const Color(0xFF19E6B0)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.8
      ..strokeCap = StrokeCap.round;

    final locked = Paint()
      ..color = const Color(0xFF397D83)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round;

    void connect(Path path, Offset a, Offset b) {
      final middleY = (a.dy + b.dy) / 2;
      path.cubicTo(a.dx, middleY, b.dx, middleY, b.dx, b.dy);
    }

    // Cada trecho acompanha a conclusão individual de seu módulo.
    var routeIndex = 0;

    for (var phase = 0; phase < 3; phase++) {
      for (var step = 0; step < 5; step++) {
        final nextIndex = routeIndex + 1;
        final moduleIndex = (phase * 5) + step;
        final path = Path()..moveTo(route[routeIndex].dx, route[routeIndex].dy);
        connect(path, route[routeIndex], route[nextIndex]);

        final isComplete =
            completedModules.length > moduleIndex &&
            completedModules[moduleIndex];

        if (isComplete) canvas.drawPath(path, glow);
        canvas.drawPath(path, isComplete ? neon : locked);
        routeIndex = nextIndex;
      }

      // Ligação entre fases: verde somente após concluir a fase.
      if (phase < 2) {
        final nextPath = Path()
          ..moveTo(route[routeIndex].dx, route[routeIndex].dy);
        connect(nextPath, route[routeIndex], route[routeIndex + 1]);

        final phaseComplete =
            completedPhases.length > phase && completedPhases[phase];
        canvas.drawPath(nextPath, phaseComplete ? neon : locked);
        if (phaseComplete) canvas.drawPath(nextPath, glow);
        routeIndex++;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _NeonJourneyPainter oldDelegate) =>
      oldDelegate.route != route ||
      oldDelegate.completedPhases != completedPhases ||
      oldDelegate.completedModules != completedModules;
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
  final int phase;

  const _AmbuxGoldReward({required this.unlocked, required this.phase});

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
          Expanded(
            child: Column(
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
                      ? 'Fase $phase concluída'
                      : 'Conclua os 5 módulos e chefões',
                  style: const TextStyle(color: Colors.white70, fontSize: 10),
                ),
              ],
            ),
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
      case '07':
      case '08':
      case '09':
      case '10':
        page = ModuleLessonsScreen(
          moduleNumber: int.parse(module.number),
          moduleTitle: module.title,
        );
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
