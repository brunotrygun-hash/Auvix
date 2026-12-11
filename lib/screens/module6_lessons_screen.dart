import 'package:flutter/material.dart';

import '../services/user_preferences.dart';
import '../services/gamification_service.dart';
import 'boss_quiz_screen.dart';
import '../theme/auvix_theme.dart';

class Module6LessonsScreen extends StatefulWidget {
  const Module6LessonsScreen({super.key});

  @override
  State<Module6LessonsScreen> createState() => _Module6LessonsScreenState();
}

class _Module6LessonsScreenState extends State<Module6LessonsScreen> {
  final List<Map<String, dynamic>> lessons = [
    {
      'title': 'O que é renda fixa?',
      'duration': '7 min',
      'sections': [
        {
          'heading': 'Entendendo a renda fixa',
          'body': 'Renda fixa é uma categoria de investimentos em que as regras de remuneração são definidas no momento da aplicação. O retorno pode ser prefixado, ligado a um indicador ou composto por uma taxa mais um índice.',
        },
        {
          'heading': 'Como funciona na prática?',
          'body': 'Ao investir, você conhece as condições contratadas, como indexador, taxa, prazo e forma de pagamento. O resultado depende dessas condições e pode variar ao longo do tempo.',
        },
        {
          'heading': 'Renda fixa não significa ausência de risco',
          'body': 'Existem riscos de crédito, liquidez, mercado e inflação. É importante avaliar quem deve pagar, quando o dinheiro poderá ser resgatado e se o retorno preserva o poder de compra.',
        },
      ],
      'question': 'O que caracteriza um investimento de renda fixa?',
      'answers': [
        'Retorno sempre positivo e sem riscos',
        'Regras de remuneração definidas no momento da aplicação',
        'Resgate imediato em qualquer situação',
        'Rentabilidade obrigatoriamente igual à inflação',
      ],
      'correct': 1,
      'explanation': 'Na renda fixa, as regras de remuneração são estabelecidas na aplicação. Isso não elimina riscos nem garante retorno positivo.',
    },
    {
      'title': 'Conhecendo o Tesouro Direto',
      'duration': '8 min',
      'sections': [
        {
          'heading': 'O que é o Tesouro Direto?',
          'body': 'O Tesouro Direto permite que pessoas físicas invistam em títulos públicos federais pela internet, por meio de instituições habilitadas. Ao comprar um título, o investidor empresta recursos ao governo federal.',
        },
        {
          'heading': 'Como o investidor recebe?',
          'body': 'Cada título possui regras próprias de remuneração e vencimento. Alguns acompanham a taxa Selic, outros têm taxa prefixada ou são ligados à inflação.',
        },
        {
          'heading': 'Quais cuidados são importantes?',
          'body': 'Os títulos estão sujeitos a riscos, incluindo oscilações de preço antes do vencimento. A venda antecipada pode resultar em valor diferente do esperado. Verifique taxas, impostos e regras de liquidez.',
        },
      ],
      'question': 'Ao comprar um título público pelo Tesouro Direto, o investidor está:',
      'answers': [
        'Comprando participação em uma empresa',
        'Emprestando recursos ao governo federal',
        'Adquirindo um imóvel do governo',
        'Recebendo rendimento sem qualquer risco',
      ],
      'correct': 1,
      'explanation': 'Os títulos públicos representam uma dívida do governo federal com o investidor, conforme as condições do título.',
    },
    {
      'title': 'Tesouro Selic, Prefixado e IPCA+',
      'duration': '9 min',
      'sections': [
        {
          'heading': 'Tesouro Selic',
          'body': 'O Tesouro Selic tem rentabilidade vinculada à taxa básica de juros. É frequentemente utilizado por quem prioriza menor sensibilidade às oscilações de preço, embora ainda existam riscos e condições de resgate.',
        },
        {
          'heading': 'Tesouro Prefixado',
          'body': 'No Tesouro Prefixado, a taxa é definida na compra. Mantido até o vencimento, o título segue as condições contratadas. Se vendido antes, seu preço pode oscilar conforme as taxas de mercado.',
        },
        {
          'heading': 'Tesouro IPCA+',
          'body': 'O Tesouro IPCA+ combina uma taxa prefixada com a variação do IPCA. O preço pode variar bastante em uma venda antecipada.',
        },
      ],
      'question':
          'Qual título combina uma taxa prefixada com a variação do IPCA?',
      'answers': [
        'Tesouro Selic',
        'Tesouro Prefixado',
        'Tesouro IPCA+',
        'Conta corrente',
      ],
      'correct': 2,
      'explanation': 'O Tesouro IPCA+ combina uma taxa definida na compra com a variação do IPCA.',
    },
    {
      'title': 'CDB, LCI e LCA',
      'duration': '9 min',
      'sections': [
        {
          'heading': 'CDB',
          'body': 'O CDB é um título emitido por bancos para captar recursos. Pode oferecer remuneração prefixada, pós-fixada ou híbrida. Observe a instituição emissora, a taxa, o vencimento e as condições de resgate.',
        },
        {
          'heading': 'LCI e LCA',
          'body': 'LCI e LCA são títulos emitidos por instituições financeiras e relacionados, respectivamente, aos setores imobiliário e do agronegócio. Possuem regras próprias de prazo, carência e remuneração.',
        },
        {
          'heading': 'Garantias e cuidados',
          'body': 'CDB, LCI e LCA podem contar com cobertura do FGC quando atendem às regras e aos limites aplicáveis. Confira emissor, conglomerado, valores e condições vigentes.',
        },
      ],
      'question': 'Qual cuidado é importante ao comparar CDB, LCI e LCA?',
      'answers': [
        'Considerar apenas a maior taxa',
        'Ignorar o banco emissor',
        'Avaliar emissor, rentabilidade, prazo, liquidez e cobertura',
        'Presumir que todos permitem resgate diário',
      ],
      'correct': 2,
      'explanation': 'A comparação deve considerar risco do emissor, prazos, liquidez e regras de eventual cobertura do FGC.',
    },
    {
      'title': 'Rentabilidade, liquidez e vencimento',
      'duration': '8 min',
      'sections': [
        {
          'heading': 'Rentabilidade',
          'body': 'Rentabilidade é o resultado obtido com o investimento. Observe se a taxa é prefixada, pós-fixada ou híbrida e considere impostos, taxas e inflação quando aplicáveis.',
        },
        {
          'heading': 'Liquidez e carência',
          'body': 'Liquidez indica a facilidade de transformar o investimento em dinheiro. Alguns produtos permitem resgate em dias úteis; outros possuem carência ou só permitem retirada no vencimento.',
        },
        {
          'heading': 'Vencimento e venda antecipada',
          'body': 'O vencimento é a data prevista para encerramento do título. Resgatar antes pode ser impossível ou gerar resultado diferente do esperado.',
        },
      ],
      'question': 'O que significa liquidez em um investimento?',
      'answers': [
        'Garantia de lucro',
        'Facilidade de transformar o investimento em dinheiro',
        'Valor mínimo obrigatório',
        'Taxa de inflação acumulada',
      ],
      'correct': 1,
      'explanation': 'Liquidez é a facilidade e a rapidez para converter um investimento em dinheiro, respeitando suas regras de resgate.',
    },
    {
      'title': 'Como comparar investimentos de renda fixa',
      'duration': '9 min',
      'sections': [
        {
          'heading': 'Compare condições equivalentes',
          'body': 'Observe remuneração, taxa, prazo, vencimento e possibilidade de resgate. Uma taxa maior pode estar associada a prazo mais longo, menor liquidez ou maior risco de crédito.',
        },
        {
          'heading': 'Considere impostos e custos',
          'body': 'O retorno líquido pode ser diferente do rendimento anunciado. Verifique a tributação aplicável, eventuais taxas e as condições de cada instituição.',
        },
        {
          'heading': 'Relacione o investimento ao seu objetivo',
          'body': 'Uma reserva para imprevistos exige atenção à disponibilidade do dinheiro. Considere prazo, diversificação e sua capacidade de suportar riscos.',
        },
      ],
      'question':
          'Qual é a melhor forma de comparar dois investimentos de renda fixa?',
      'answers': [
        'Escolher sempre a maior taxa',
        'Comparar apenas o valor mínimo',
        'Avaliar retorno líquido, riscos, prazo, liquidez e objetivo',
        'Ignorar as condições de resgate',
      ],
      'correct': 2,
      'explanation': 'Uma comparação completa considera retorno líquido, riscos, prazos, liquidez e compatibilidade com o objetivo financeiro.',
    },
  ];

  Set<int> completedLessons = {};
  bool bossApproved = false;
  int? activeLesson;
  int? selectedAnswer;
  bool showResult = false;

  @override
  void initState() {
    super.initState();
    _loadProgress();
  }

  Future<void> _loadProgress() async {
    final prefs = await UserPreferences.getInstance();
    final completed = <int>{};

    for (int i = 0; i < lessons.length; i++) {
      final number = (i + 1).toString().padLeft(2, '0');
      if (prefs.getBool('module_06_lesson_${number}_completed') ?? false) {
        completed.add(i);
      }
    }

    final approved = await GamificationService.isBossApproved(6);

    if (mounted) {
      setState(() {
        completedLessons = completed;
        bossApproved = approved;
      });
    }
  }

  Future<void> _completeLesson(int index) async {
    final prefs = await UserPreferences.getInstance();
    final number = (index + 1).toString().padLeft(2, '0');

    await prefs.setBool('module_06_lesson_${number}_completed', true);

    if (!mounted) return;

    setState(() {
      completedLessons.add(index);
      activeLesson = null;
      selectedAnswer = null;
      showResult = false;
    });
  }

  Future<void> _openBossQuiz() async {
    if (completedLessons.length != lessons.length) return;

    await Navigator.push<bool>(
      context,
      MaterialPageRoute<bool>(
        builder: (_) => BossQuizScreen(
          moduleNumber: 6,
          moduleTitle: 'Renda fixa: investindo com estratégia',
          questions: BossQuizScreen.module06Questions,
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
        title: const Text('Módulo 06'),
        leading: activeLesson == null
            ? null
            : IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => setState(() {
                  activeLesson = null;
                  selectedAnswer = null;
                  showResult = false;
                }),
              ),
      ),
      body: activeLesson == null
          ? _buildLessonList()
          : _buildLessonDetail(activeLesson!),
    );
  }

  Widget _buildLessonList() {
    final progress = completedLessons.length / lessons.length;

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text(
          'Renda fixa: investindo com estratégia',
          style: TextStyle(
            color: AuvixTheme.text,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Aprenda a investir em renda fixa, comparar taxas e entender riscos, prazos e liquidez.',
          style: TextStyle(color: AuvixTheme.muted, fontSize: 15),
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
                  color: completed ? AuvixTheme.background : AuvixTheme.accent,
                ),
              ),
              title: Text(
                lesson['title'] as String,
                style: const TextStyle(
                  color: AuvixTheme.text,
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(
                '${lesson['duration']} • ${completed ? 'Concluída' : 'Aula'}',
                style: const TextStyle(color: AuvixTheme.muted),
              ),
              trailing: const Icon(
                Icons.chevron_right,
                color: AuvixTheme.accent,
              ),
              onTap: () => setState(() {
                activeLesson = index;
                selectedAnswer = null;
                showResult = false;
              }),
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
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: AuvixTheme.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: bossApproved
                    ? AuvixTheme.accent
                    : const Color(0xFFFFC857),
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
                      onPressed: _openBossQuiz,
                      icon: const Icon(Icons.workspace_premium_rounded),
                      label: const Text('Enfrentar chefão'),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildLessonDetail(int index) {
    final lesson = lessons[index];
    final sections = lesson['sections'] as List<Map<String, String>>;
    final answers = lesson['answers'] as List<String>;
    final correct = lesson['correct'] as int;
    final isCorrect = selectedAnswer == correct;

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          lesson['title'] as String,
          style: const TextStyle(
            color: AuvixTheme.text,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Leitura • ${lesson['duration']}',
          style: const TextStyle(color: AuvixTheme.muted),
        ),
        const SizedBox(height: 20),
        ...sections.map(
          (section) => Padding(
            padding: const EdgeInsets.only(bottom: 22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  section['heading']!,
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
          lesson['question'] as String,
          style: const TextStyle(color: AuvixTheme.text, fontSize: 16),
        ),
        const SizedBox(height: 12),
        ...List.generate(answers.length, (answerIndex) {
          final isSelected = selectedAnswer == answerIndex;
          Color borderColor = const Color(0xFF183A4A);
          if (showResult && answerIndex == correct) {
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
                String.fromCharCode(65 + answerIndex) +
                    ". " +
                    answers[answerIndex],
                style: TextStyle(
                  color: showResult && answerIndex == correct
                      ? AuvixTheme.background
                      : AuvixTheme.text,
                ),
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
            lesson['explanation'] as String,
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
            onPressed: () => setState(() {
              selectedAnswer = null;
              showResult = false;
            }),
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
