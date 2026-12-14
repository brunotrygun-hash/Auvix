import 'user_preferences.dart';

class GamificationBadge {
  final String title;
  final String description;
  final String assetPath;

  const GamificationBadge({
    required this.title,
    required this.description,
    required this.assetPath,
  });
}

class GamificationSummary {
  final int xp;
  final int completedLessons;
  final int totalLessons;
  final int level;
  final int xpInLevel;
  final int xpForNextLevel;
  final int completedModules;
  final Map<int, int> completedLessonsByModule;
  final List<GamificationBadge> badges;

  const GamificationSummary({
    required this.xp,
    required this.completedLessons,
    required this.totalLessons,
    required this.level,
    required this.xpInLevel,
    required this.xpForNextLevel,
    required this.completedModules,
    required this.completedLessonsByModule,
    required this.badges,
  });

  double get levelProgress =>
      xpForNextLevel == 0 ? 0 : xpInLevel / xpForNextLevel;
}

class GamificationService {
  static const int xpPerLesson = 100;
  static const int xpPerLevel = 500;

  // Para adicionar novos módulos futuramente, basta incluí-los aqui.
  static const Map<int, int> moduleLessonCounts = {
    1: 5,
    2: 5,
    3: 6,
    4: 4,
    5: 5,
    6: 6,
    7: 6,
    8: 6,
    9: 6,
    10: 6,
  };

  static String _completionKey(int module, int lesson) {
    final number = lesson.toString().padLeft(2, '0');

    if (module == 1) {
      return lesson == 1 ? 'lesson_01_completed' : 'lesson_${lesson}_completed';
    }

    return 'module_${module.toString().padLeft(2, '0')}_lesson_${number}_completed';
  }

  static const int bossApprovalPercent = 70;

  static String _bossApprovalKey(int module) =>
      'journey_boss_module_${module}_approved';

  static String _bossScoreKey(int module) =>
      'journey_boss_module_${module}_score';

  static Future<bool> isModuleUnlocked(int module) async {
    if (module < 1) return false;
    if (module == 1) return true;

    final prefs = await UserPreferences.getInstance();
    final lessonCount = moduleLessonCounts[module];

    if (lessonCount == null) return false;

    if (module >= 7 && module <= 10) {
      final previousModule = module - 1;
      final previousLessonCount = moduleLessonCounts[previousModule];
      if (previousLessonCount == null) return false;
      for (var lesson = 1; lesson <= previousLessonCount; lesson++) {
        if (!(prefs.getBool(_completionKey(previousModule, lesson)) ?? false)) {
          return false;
        }
      }
      return prefs.getBool(_bossApprovalKey(previousModule)) ?? false;
    }

    // Mantém acessíveis os módulos que o usuário já começou.
    for (var lesson = 1; lesson <= lessonCount; lesson++) {
      if (prefs.getBool(_completionKey(module, lesson)) ?? false) {
        return true;
      }
    }

    final previousModule = module - 1;
    final previousLessonCount = moduleLessonCounts[previousModule];

    if (previousLessonCount == null) return false;

    for (var lesson = 1; lesson <= previousLessonCount; lesson++) {
      if (!(prefs.getBool(_completionKey(previousModule, lesson)) ?? false)) {
        return false;
      }
    }

    return prefs.getBool(_bossApprovalKey(previousModule)) ?? false;
  }

  static Future<bool> isBossApproved(int module) async {
    if (module < 1) return false;
    final prefs = await UserPreferences.getInstance();
    return prefs.getBool(_bossApprovalKey(module)) ?? false;
  }

  static Future<bool> registerBossResult({
    required int module,
    required int correctAnswers,
    required int totalQuestions,
  }) async {
    if (module < 1 ||
        totalQuestions <= 0 ||
        correctAnswers < 0 ||
        correctAnswers > totalQuestions) {
      throw ArgumentError('Resultado do chefão inválido.');
    }

    final score = (correctAnswers * 100 / totalQuestions).round();
    final prefs = await UserPreferences.getInstance();

    await prefs.setInt(_bossScoreKey(module), score);

    if (score < bossApprovalPercent) return false;
    await prefs.setBool(_bossApprovalKey(module), true);
    return true;
  }

  static Future<GamificationSummary> load() async {
    final prefs = await UserPreferences.getInstance();

    var completedLessons = 0;
    var completedModules = 0;
    var totalLessons = 0;
    final completedLessonsByModule = <int, int>{};

    for (final module in moduleLessonCounts.entries) {
      final moduleNumber = module.key;
      final lessonCount = module.value;

      totalLessons += lessonCount;
      var completedInModule = 0;

      for (var lesson = 1; lesson <= lessonCount; lesson++) {
        if (prefs.getBool(_completionKey(moduleNumber, lesson)) ?? false) {
          completedLessons++;
          completedInModule++;
        }
      }

      completedLessonsByModule[moduleNumber] = completedInModule;

      if (completedInModule == lessonCount) {
        completedModules++;
      }
    }

    final xp = completedLessons * xpPerLesson;
    final level = (xp ~/ xpPerLevel) + 1;
    final xpInLevel = xp % xpPerLevel;

    final badges = <GamificationBadge>[];

    if (completedLessons >= 1) {
      badges.add(
        const GamificationBadge(
          title: 'Primeiro passo',
          description: 'Concluiu sua primeira aula.',
          assetPath: 'assets/gamification/achievement_star.png',
        ),
      );
    }

    if (completedLessons >= 5) {
      badges.add(
        const GamificationBadge(
          title: 'Dedicado',
          description: 'Concluiu 5 aulas.',
          assetPath: 'assets/gamification/achievement_medal.png',
        ),
      );
    }

    if (completedLessons >= 10) {
      badges.add(
        const GamificationBadge(
          title: 'Aprendiz',
          description: 'Concluiu 10 aulas.',
          assetPath: 'assets/gamification/achievement_book.png',
        ),
      );
    }

    if (completedLessons >= 20) {
      badges.add(
        const GamificationBadge(
          title: 'Investidor em evolução',
          description: 'Concluiu 20 aulas.',
          assetPath: 'assets/gamification/achievement_growth.png',
        ),
      );
    }

    if (completedModules >= 1) {
      badges.add(
        const GamificationBadge(
          title: 'Módulo concluído',
          description: 'Finalizou um módulo completo.',
          assetPath: 'assets/gamification/achievement_shield.png',
        ),
      );
    }

    if (completedModules >= 3) {
      badges.add(
        const GamificationBadge(
          title: 'Conhecimento avançado',
          description: 'Finalizou 3 módulos completos.',
          assetPath: 'assets/gamification/achievement_shield.png',
        ),
      );
    }

    if (completedLessons == totalLessons && totalLessons > 0) {
      badges.add(
        const GamificationBadge(
          title: 'Jornada completa',
          description: 'Concluiu todas as aulas disponíveis.',
          assetPath: 'assets/gamification/achievement_trophy.png',
        ),
      );
    }

    return GamificationSummary(
      xp: xp,
      completedLessons: completedLessons,
      totalLessons: totalLessons,
      level: level,
      xpInLevel: xpInLevel,
      xpForNextLevel: xpPerLevel,
      completedModules: completedModules,
      completedLessonsByModule: completedLessonsByModule,
      badges: badges,
    );
  }
}
