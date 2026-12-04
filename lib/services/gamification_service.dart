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
  };

  static String _completionKey(int module, int lesson) {
    final number = lesson.toString().padLeft(2, '0');

    if (module == 1) {
      return lesson == 1 ? 'lesson_01_completed' : 'lesson_${lesson}_completed';
    }

    return 'module_${module.toString().padLeft(2, '0')}_lesson_${number}_completed';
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
