import 'package:flutter/material.dart';

import '../services/gamification_service.dart';
import '../theme/auvix_theme.dart';

class BossQuestion {
  final String question;
  final List<String> answers;
  final int correctAnswer;
  final String explanation;

  const BossQuestion({
    required this.question,
    required this.answers,
    required this.correctAnswer,
    required this.explanation,
  });
}

class BossQuizScreen extends StatefulWidget {
  final int moduleNumber;
  final String moduleTitle;
  final List<BossQuestion> questions;

  const BossQuizScreen({
    super.key,
    required this.moduleNumber,
    required this.moduleTitle,
    required this.questions,
  });

  static const module01Questions = <BossQuestion>[
    BossQuestion(
      question:
          'Qual característica diferencia a renda fixa da renda variável?',
      answers: [
        'A renda fixa nunca apresenta riscos.',
        'A renda fixa possui regras de remuneração definidas, enquanto os preços da renda variável podem oscilar.',
        'A renda variável garante ganhos maiores.',
        'Ações são investimentos de renda fixa.',
      ],
      correctAnswer: 1,
      explanation: 'A renda fixa segue regras de remuneração definidas. Já os ativos de renda variável podem oscilar de preço e apresentar perdas.',
    ),
    BossQuestion(
      question: 'Uma pessoa investiu e obteve um resultado diferente do esperado. O que isso demonstra?',
      answers: [
        'Que todo investimento é uma fraude.',
        'Que o investimento deveria garantir lucro.',
        'Que existe risco e incerteza nos resultados.',
        'Que os juros compostos deixaram de funcionar.',
      ],
      correctAnswer: 2,
      explanation: 'Risco é a possibilidade de o resultado ser diferente do esperado, inclusive com perdas.',
    ),
    BossQuestion(
      question:
          'Sobre a relação entre risco e retorno, qual afirmação está correta?',
      answers: [
        'Assumir mais risco garante retorno maior.',
        'Investimentos com risco nunca podem apresentar ganhos.',
        'O retorno esperado deve ser avaliado junto com os riscos e as incertezas.',
        'Quanto maior o retorno prometido, menor será o risco.',
      ],
      correctAnswer: 2,
      explanation: 'Uma possibilidade de retorno maior pode vir acompanhada de mais riscos ou incertezas. Não existe garantia de ganho.',
    ),
    BossQuestion(
      question: 'Uma aplicação tem capitalização composta. O que acontece com os rendimentos acumulados?',
      answers: [
        'Eles podem entrar na base de cálculo dos rendimentos seguintes.',
        'Eles são sempre retirados da aplicação.',
        'Eles eliminam os riscos do investimento.',
        'Eles impedem novos aportes.',
      ],
      correctAnswer: 0,
      explanation: 'Nos juros compostos, os rendimentos acumulados passam a compor a base de cálculo dos períodos seguintes.',
    ),
    BossQuestion(
      question: 'Uma pessoa faz aportes regulares durante vários anos. O que deve considerar ao analisar uma simulação?',
      answers: [
        'Que o resultado calculado será garantido.',
        'Que taxas, tempo e aportes influenciam o resultado, mas o desempenho real pode ser diferente.',
        'Que os aportes eliminam qualquer possibilidade de perda.',
        'Que o tempo não influencia os juros compostos.',
      ],
      correctAnswer: 1,
      explanation: 'A simulação depende das taxas, do tempo e dos aportes informados. Ela é um cenário matemático, não uma previsão garantida.',
    ),
    BossQuestion(
      question: 'Qual é uma boa maneira de transformar um desejo em objetivo financeiro?',
      answers: [
        'Investir sem definir quanto dinheiro será necessário.',
        'Escolher qualquer ativo que esteja valorizando.',
        'Definir valor, prazo e uma capacidade realista de poupar.',
        'Ignorar as despesas essenciais.',
      ],
      correctAnswer: 2,
      explanation: 'Um objetivo claro considera o valor necessário, o prazo e quanto é possível guardar sem comprometer despesas essenciais.',
    ),
    BossQuestion(
      question: 'Uma pessoa precisa de dinheiro para uma emergência inesperada. O que deve considerar na reserva?',
      answers: [
        'Somente a possibilidade de valorização elevada.',
        'Liquidez, riscos compatíveis e facilidade de acesso ao dinheiro.',
        'Investimentos que impeçam qualquer resgate.',
        'Ativos escolhidos apenas pelo desempenho recente.',
      ],
      correctAnswer: 1,
      explanation: 'A reserva de emergência deve considerar a necessidade de acesso ao dinheiro e riscos compatíveis com essa finalidade.',
    ),
  ];

  static const module02Questions = <BossQuestion>[
    BossQuestion(
      question: 'Qual é a principal função da B3?',
      answers: [
        'Definir o lucro das empresas.',
        'Administrar ambientes de negociação e infraestrutura do mercado.',
        'Garantir ganhos aos investidores.',
        'Escolher ações para cada pessoa.',
      ],
      correctAnswer: 1,
      explanation: 'A B3 oferece infraestrutura para negociação, registro e liquidação de operações.',
    ),
    BossQuestion(
      question: 'Qual é o papel de uma corretora?',
      answers: [
        'Garantir lucro nos investimentos.',
        'Substituir o Banco Central.',
        'Intermediar o acesso aos produtos e mercados financeiros.',
        'Definir o preço futuro das ações.',
      ],
      correctAnswer: 2,
      explanation: 'A corretora permite ao investidor acessar produtos e ambientes de negociação.',
    ),
    BossQuestion(
      question: 'O que é ticker?',
      answers: [
        'Código que identifica um ativo na bolsa.',
        'Quantidade de lucro da empresa.',
        'Taxa de juros da economia.',
        'Número da conta bancária.',
      ],
      correctAnswer: 0,
      explanation: 'Ticker é o código utilizado para identificar um ativo negociado na bolsa.',
    ),
    BossQuestion(
      question: 'Qual a diferença entre ordem a mercado e ordem limitada?',
      answers: [
        'A limitada sempre garante lucro.',
        'A ordem a mercado só serve para venda.',
        'As duas são executadas obrigatoriamente pelo mesmo preço.',
        'A mercado prioriza execução; a limitada estabelece um preço máximo ou mínimo.',
      ],
      correctAnswer: 3,
      explanation: 'A ordem limitada define o preço aceito; a ordem a mercado prioriza a execução disponível.',
    ),
  ];

  static const module03Questions = <BossQuestion>[
    BossQuestion(
      question: 'O que significa comprar uma ação?',
      answers: [
        'Emprestar dinheiro ao governo.',
        'Tornar-se proprietário de uma pequena parte da empresa.',
        'Garantir juros mensais.',
        'Adquirir um título de renda fixa.',
      ],
      correctAnswer: 1,
      explanation:
          'A ação representa uma fração do capital social de uma companhia.',
    ),
    BossQuestion(
      question: 'Qual característica está associada às ações ordinárias (ON)?',
      answers: [
        'Garantia de dividendos fixos.',
        'Ausência de riscos.',
        'Direito de voto nas assembleias, conforme as regras aplicáveis.',
        'Resgate obrigatório pelo valor investido.',
      ],
      correctAnswer: 2,
      explanation: 'As ações ordinárias normalmente conferem direito de voto ao acionista.',
    ),
    BossQuestion(
      question: 'Como funciona um Fundo de Investimento Imobiliário?',
      answers: [
        'Reúne recursos para investir em ativos ligados ao mercado imobiliário.',
        'Garante valorização de todos os imóveis.',
        'Funciona como conta poupança.',
        'Elimina os riscos imobiliários.',
      ],
      correctAnswer: 0,
      explanation: 'Os FIIs reúnem recursos de investidores para aplicar em empreendimentos ou títulos imobiliários.',
    ),
    BossQuestion(
      question: 'O que avaliar antes de investir em um FII?',
      answers: [
        'Somente o valor da cota.',
        'Apenas o rendimento do último mês.',
        'A promessa de distribuição garantida.',
        'Vacância, ativos, gestão, riscos e características do fundo.',
      ],
      correctAnswer: 3,
      explanation: 'A análise deve considerar os ativos, a gestão, a vacância e os riscos do fundo.',
    ),
  ];

  static const module04Questions = <BossQuestion>[
    BossQuestion(
      question: 'O que é risco de liquidez?',
      answers: [
        'Possibilidade de rendimento maior.',
        'Dificuldade de transformar um investimento em dinheiro sem demora ou perdas relevantes.',
        'Garantia de venda imediata.',
        'Variação diária da inflação.',
      ],
      correctAnswer: 1,
      explanation:
          'É a dificuldade de vender ou resgatar um ativo quando necessário.',
    ),
    BossQuestion(
      question: 'Qual é o principal objetivo da diversificação?',
      answers: [
        'Eliminar completamente os riscos.',
        'Concentrar o dinheiro no ativo que mais subiu.',
        'Distribuir investimentos para reduzir riscos específicos.',
        'Garantir rentabilidade positiva.',
      ],
      correctAnswer: 2,
      explanation: 'A diversificação pode reduzir riscos específicos, mas não elimina os riscos do mercado.',
    ),
    BossQuestion(
      question: 'Por que diversificar entre setores pode ser útil?',
      answers: [
        'Setores diferentes podem reagir de maneiras distintas à economia.',
        'Todas as empresas terão o mesmo desempenho.',
        'Isso impede qualquer queda.',
        'Setores diferentes não possuem riscos.',
      ],
      correctAnswer: 0,
      explanation: 'A diversificação setorial reduz a dependência de um único segmento econômico.',
    ),
    BossQuestion(
      question: 'O que deve orientar a distribuição dos investimentos?',
      answers: [
        'Somente a rentabilidade do último ano.',
        'A indicação de desconhecidos.',
        'A escolha aleatória dos ativos.',
        'Objetivos, prazo, liquidez e tolerância ao risco.',
      ],
      correctAnswer: 3,
      explanation: 'A alocação deve considerar os objetivos e as condições do investidor.',
    ),
  ];

  static const module05Questions = <BossQuestion>[
    BossQuestion(
      question: 'Por que analisar indicadores financeiros em conjunto?',
      answers: [
        'Um único indicador revela toda a situação.',
        'Indicadores diferentes mostram aspectos distintos do negócio.',
        'Indicadores eliminam a necessidade de estudar a empresa.',
        'Todos medem exatamente a mesma coisa.',
      ],
      correctAnswer: 1,
      explanation: 'A análise conjunta oferece uma visão mais ampla da situação da empresa.',
    ),
    BossQuestion(
      question: 'Qual é a diferença entre receita e lucro?',
      answers: [
        'Receita e lucro são sempre iguais.',
        'Lucro é o total de vendas antes dos custos.',
        'Receita vem das vendas; lucro considera também custos e despesas.',
        'Receita é apenas o dinheiro dos acionistas.',
      ],
      correctAnswer: 2,
      explanation: 'O lucro considera custos, despesas e outros resultados sobre a receita.',
    ),
    BossQuestion(
      question:
          'Por que não avaliar uma empresa apenas pelo lucro de um período?',
      answers: [
        'É necessário observar também dívidas, caixa, histórico e contexto.',
        'O lucro nunca tem utilidade.',
        'Empresas não precisam controlar despesas.',
        'O preço da ação determina sozinho a saúde financeira.',
      ],
      correctAnswer: 0,
      explanation: 'Um único resultado não revela toda a situação financeira e operacional da empresa.',
    ),
    BossQuestion(
      question: 'Qual atitude é adequada ao acompanhar investimentos?',
      answers: [
        'Ignorar mudanças nos resultados.',
        'Comprar sempre os ativos que mais subiram.',
        'Decidir apenas por comentários nas redes sociais.',
        'Consultar fontes confiáveis e revisar os investimentos periodicamente.',
      ],
      correctAnswer: 3,
      explanation: 'Informações confiáveis e revisões periódicas ajudam a manter os investimentos alinhados aos objetivos.',
    ),
  ];

  static const module06Questions = <BossQuestion>[
    BossQuestion(
      question: 'O que caracteriza um título prefixado?',
      answers: [
        'A taxa é definida no momento da aplicação.',
        'A rentabilidade acompanha exclusivamente o IPCA.',
        'O rendimento muda diariamente conforme a bolsa.',
        'O investimento não possui data de vencimento.',
      ],
      correctAnswer: 0,
      explanation: 'No título prefixado, a taxa é definida na contratação. A venda antecipada pode gerar oscilações no preço.',
    ),
    BossQuestion(
      question: 'Qual é a característica do Tesouro IPCA+?',
      answers: [
        'Acompanha somente a taxa Selic.',
        'Combina uma taxa prefixada com a variação do IPCA.',
        'Oferece rendimento fixo sem relação com a inflação.',
        'Representa uma participação em empresas.',
      ],
      correctAnswer: 1,
      explanation: 'O Tesouro IPCA+ combina uma taxa prefixada com a variação do índice oficial de inflação.',
    ),
    BossQuestion(
      question: 'O que deve ser analisado antes de investir em um CDB?',
      answers: [
        'Somente o nome do banco.',
        'Apenas a maior taxa anunciada.',
        'Emissor, rentabilidade, prazo, liquidez e eventual cobertura do FGC.',
        'Somente o valor mínimo da aplicação.',
      ],
      correctAnswer: 2,
      explanation: 'É importante avaliar o emissor, as condições do título e as regras de eventual cobertura do FGC.',
    ),
    BossQuestion(
      question: 'O que significa liquidez em um investimento?',
      answers: [
        'A garantia de rendimento positivo.',
        'A ausência de risco de crédito.',
        'O aumento automático da rentabilidade.',
        'A facilidade de transformar o investimento em dinheiro.',
      ],
      correctAnswer: 3,
      explanation: 'Liquidez representa a facilidade de converter o investimento em dinheiro, respeitando as condições de resgate.',
    ),
  ];

  @override
  State<BossQuizScreen> createState() => _BossQuizScreenState();
}

class _BossQuizScreenState extends State<BossQuizScreen> {
  int questionIndex = 0;
  int correctAnswers = 0;
  int? selectedAnswer;
  bool answered = false;
  bool finished = false;
  bool approved = false;
  bool savingResult = false;

  BossQuestion get currentQuestion => widget.questions[questionIndex];

  Future<void> _confirmAnswer() async {
    if (selectedAnswer == null || answered) return;

    final correct = selectedAnswer == currentQuestion.correctAnswer;

    setState(() {
      answered = true;
      if (correct) correctAnswers++;
    });
  }

  Future<void> _nextQuestion() async {
    if (questionIndex + 1 < widget.questions.length) {
      setState(() {
        questionIndex++;
        selectedAnswer = null;
        answered = false;
      });
      return;
    }

    await _finishQuiz();
  }

  Future<void> _finishQuiz() async {
    setState(() => savingResult = true);

    try {
      final result = await GamificationService.registerBossResult(
        module: widget.moduleNumber,
        correctAnswers: correctAnswers,
        totalQuestions: widget.questions.length,
      );

      if (!mounted) return;

      setState(() {
        approved = result;
        finished = true;
        savingResult = false;
      });
    } catch (error) {
      if (!mounted) return;

      setState(() => savingResult = false);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Não foi possível salvar o resultado. Tente novamente.',
          ),
        ),
      );
    }
  }

  void _retryQuiz() {
    setState(() {
      questionIndex = 0;
      correctAnswers = 0;
      selectedAnswer = null;
      answered = false;
      finished = false;
      approved = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final score = widget.questions.isEmpty
        ? 0
        : (correctAnswers * 100 / widget.questions.length).round();

    return Scaffold(
      backgroundColor: AuvixTheme.background,
      appBar: AppBar(
        backgroundColor: AuvixTheme.background,
        foregroundColor: AuvixTheme.text,
        title: const Text(
          'CHEFÃO DA JORNADA',
          style: TextStyle(fontWeight: FontWeight.w900),
        ),
      ),
      body: SafeArea(
        child: widget.questions.isEmpty
            ? const Center(
                child: Text(
                  'Este desafio está sendo preparado.',
                  style: TextStyle(color: AuvixTheme.text),
                ),
              )
            : finished
            ? _buildResult(score)
            : _buildQuestion(),
      ),
    );
  }

  Widget _buildQuestion() {
    final question = currentQuestion;
    final progress = (questionIndex + 1) / widget.questions.length;

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Icon(
          Icons.workspace_premium_rounded,
          color: Color(0xFFFFC857),
          size: 58,
        ),
        const SizedBox(height: 12),
        Text(
          'MÓDULO ${widget.moduleNumber.toString().padLeft(2, '0')}',
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: AuvixTheme.accent,
            fontWeight: FontWeight.w900,
            letterSpacing: 1.5,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          widget.moduleTitle,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: AuvixTheme.text,
            fontSize: 20,
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(height: 24),
        LinearProgressIndicator(
          value: progress,
          minHeight: 8,
          backgroundColor: AuvixTheme.surface2,
          valueColor: const AlwaysStoppedAnimation(AuvixTheme.accent),
        ),
        const SizedBox(height: 10),
        Text(
          'Pergunta ${questionIndex + 1} de ${widget.questions.length}',
          textAlign: TextAlign.center,
          style: const TextStyle(color: AuvixTheme.muted),
        ),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: AuvixTheme.surface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: const Color(0xFF20505A)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                question.question,
                style: const TextStyle(
                  color: AuvixTheme.text,
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 18),
              ...List.generate(question.answers.length, (index) {
                final isSelected = selectedAnswer == index;
                final isCorrect = index == question.correctAnswer;

                final color = !answered
                    ? (isSelected ? AuvixTheme.accent : AuvixTheme.muted)
                    : isCorrect
                    ? AuvixTheme.accent
                    : isSelected
                    ? AuvixTheme.danger
                    : AuvixTheme.muted;

                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: InkWell(
                    onTap: answered
                        ? null
                        : () => setState(() => selectedAnswer = index),
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AuvixTheme.surface2
                            : AuvixTheme.background,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: color),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            answered && isCorrect
                                ? Icons.check_circle
                                : answered && isSelected
                                ? Icons.cancel
                                : isSelected
                                ? Icons.radio_button_checked
                                : Icons.radio_button_unchecked,
                            color: color,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              question.answers[index],
                              style: const TextStyle(
                                color: AuvixTheme.text,
                                height: 1.4,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
              if (answered) ...[
                const SizedBox(height: 8),
                Text(
                  question.explanation,
                  style: const TextStyle(color: AuvixTheme.muted, height: 1.5),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 20),
        FilledButton(
          onPressed: savingResult
              ? null
              : answered
              ? _nextQuestion
              : selectedAnswer == null
              ? null
              : _confirmAnswer,
          style: FilledButton.styleFrom(
            backgroundColor: AuvixTheme.accent,
            foregroundColor: AuvixTheme.background,
            padding: const EdgeInsets.symmetric(vertical: 16),
          ),
          child: savingResult
              ? const CircularProgressIndicator()
              : Text(
                  answered
                      ? questionIndex + 1 == widget.questions.length
                            ? 'Ver resultado'
                            : 'Próxima pergunta'
                      : 'Confirmar resposta',
                  style: const TextStyle(fontWeight: FontWeight.w900),
                ),
        ),
      ],
    );
  }

  Widget _buildResult(int score) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              approved
                  ? 'assets/gamification/achievement_medal.png'
                  : 'assets/gamification/achievement_shield.png',
              width: 116,
              height: 116,
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) => Icon(
                approved ? Icons.workspace_premium : Icons.lock,
                color: approved ? const Color(0xFFFFC857) : AuvixTheme.muted,
                size: 90,
              ),
            ),
            const SizedBox(height: 18),
            Text(
              approved ? 'CHEFÃO DERROTADO!' : 'VOCÊ AINDA NÃO PASSOU',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: approved ? AuvixTheme.accent : AuvixTheme.danger,
                fontSize: 23,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              '$correctAnswers de ${widget.questions.length} acertos • $score%',
              style: const TextStyle(
                color: AuvixTheme.text,
                fontSize: 19,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              approved
                  ? 'Você conquistou a medalha e foi aprovado! O próximo módulo poderá ser liberado.'
                  : 'A nota mínima é ${GamificationService.bossApprovalPercent}%. Revise o conteúdo e tente novamente agora.',
              textAlign: TextAlign.center,
              style: const TextStyle(color: AuvixTheme.muted, height: 1.6),
            ),
            const SizedBox(height: 24),
            if (approved)
              FilledButton.icon(
                onPressed: () => Navigator.pop(context, true),
                icon: const Icon(Icons.check_circle),
                label: const Text('Concluir desafio'),
              )
            else
              FilledButton.icon(
                onPressed: _retryQuiz,
                icon: const Icon(Icons.refresh),
                label: const Text('Tentar novamente'),
              ),
          ],
        ),
      ),
    );
  }
}
