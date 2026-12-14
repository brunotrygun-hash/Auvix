import '../screens/boss_quiz_screen.dart';

class ModuleLessonData {
  final String title;
  final String duration;
  final List<Map<String, String>> sections;
  final String question;
  final List<String> answers;
  final int correct;
  final String explanation;

  const ModuleLessonData({
    required this.title,
    required this.duration,
    required this.sections,
    required this.question,
    required this.answers,
    required this.correct,
    required this.explanation,
  });
}

class Modules0710Data {
  static const Map<int, List<ModuleLessonData>> lessons = {
    7: [
      ModuleLessonData(
        title: 'Por que diversificar investimentos?',
        duration: '8 min',
        sections: [
          {
            'heading': '1. O princípio da diversificação',
            'body': 'Diversificar significa distribuir os recursos entre diferentes investimentos, em vez de concentrar todo o patrimônio em um único ativo. O objetivo é reduzir a dependência de um investimento específico. Se uma empresa enfrentar dificuldades, o impacto tende a ser menor quando ela representa apenas uma parte da carteira.',
          },
          {
            'heading': '2. Risco específico e risco de mercado',
            'body': 'O risco específico está relacionado a uma empresa, emissor ou ativo. Problemas de gestão, endividamento ou perda de clientes podem afetá-lo diretamente. Já o risco de mercado envolve fatores amplos, como crises econômicas, juros e inflação. A diversificação pode reduzir riscos específicos, mas não elimina os riscos que afetam o mercado como um todo.',
          },
          {
            'heading': '3. Exemplo prático',
            'body': 'Imagine uma carteira de R\$ 10.000 concentrada em ações de uma única empresa. Uma dificuldade inesperada nessa companhia pode comprometer grande parte do patrimônio. Em uma carteira distribuída entre renda fixa, ações de diferentes setores e outros ativos, o resultado de um investimento não determina sozinho o desempenho total. Diversificar não garante lucro nem impede perdas.',
          },
        ],
        question: 'Qual é o principal objetivo da diversificação?',
        answers: [
          'Eliminar completamente qualquer possibilidade de perda.',
          'Reduzir a dependência de um único investimento.',
          'Garantir rentabilidade superior ao CDI.',
          'Evitar que os ativos sofram oscilações de preço.',
        ],
        correct: 1,
        explanation: 'A diversificação distribui os recursos entre diferentes investimentos e reduz a concentração de riscos específicos. Ela não elimina perdas nem garante rentabilidade.',
      ),
      ModuleLessonData(
        title: 'Conhecendo as classes de ativos',
        duration: '9 min',
        sections: [
          {
            'heading': '1. Renda fixa',
            'body': 'Na renda fixa, a remuneração segue regras conhecidas no momento da aplicação, embora o resultado possa depender de indicadores e condições do contrato. Exemplos incluem títulos públicos, CDBs, LCIs e LCAs. É importante avaliar emissor, prazo, liquidez, tributação e riscos envolvidos.',
          },
          {
            'heading': '2. Renda variável',
            'body': 'Ações representam participações em empresas negociadas no mercado. ETFs são fundos negociados em bolsa que buscam acompanhar um índice ou estratégia. FIIs são fundos imobiliários cujas cotas podem ser negociadas em bolsa. Esses ativos podem apresentar oscilações de preço e não oferecem retorno garantido.',
          },
          {
            'heading': '3. Funções diferentes na carteira',
            'body': 'As classes de ativos possuem características distintas de risco, liquidez, prazo e comportamento. A renda fixa pode cumprir funções de previsibilidade e reserva, enquanto ações e fundos oferecem exposição ao crescimento de empresas ou ao mercado imobiliário. A composição depende dos objetivos, do horizonte e da tolerância a riscos do investidor.',
          },
        ],
        question: 'Qual alternativa apresenta corretamente uma característica das ações?',
        answers: [
          'São títulos com rentabilidade sempre definida no momento da compra.',
          'Representam participação no capital de uma empresa.',
          'Garantem pagamentos mensais ao investidor.',
          'Possuem proteção automática contra perdas de mercado.',
        ],
        correct: 1,
        explanation: 'A ação representa uma fração do capital social de uma companhia. Seu preço pode subir ou cair, e dividendos não são garantidos.',
      ),
      ModuleLessonData(
        title: 'Diversificação entre setores e mercados',
        duration: '8 min',
        sections: [
          {
            'heading': '1. Diversificação setorial',
            'body': 'Empresas de setores diferentes podem reagir de maneiras distintas ao cenário econômico. Bancos, energia, consumo, tecnologia e saúde possuem fontes de receita, custos e riscos próprios. Investir em várias empresas do mesmo setor pode manter uma concentração elevada, mesmo quando existem muitos ativos na carteira.',
          },
          {
            'heading': '2. Diversificação geográfica',
            'body': 'Investimentos em diferentes países e regiões permitem acessar economias, moedas e mercados distintos. Essa exposição pode reduzir a dependência de um único país, mas também introduz riscos cambiais, políticos, regulatórios e diferenças de tributação.',
          },
          {
            'heading': '3. Quantidade não é sinônimo de diversificação',
            'body': 'Ter vinte ativos não significa necessariamente possuir uma carteira diversificada. Se todos forem empresas do mesmo segmento ou reagirem de maneira semelhante aos mesmos fatores, a carteira pode continuar concentrada. É necessário analisar a origem dos riscos e a exposição efetiva de cada posição.',
          },
        ],
        question: 'Uma carteira possui ações de dez bancos diferentes. Qual risco ainda merece atenção?',
        answers: [
          'Concentração no setor financeiro.',
          'Ausência total de risco específico.',
          'Garantia de correlação negativa entre os bancos.',
          'Impossibilidade de perdas simultâneas.',
        ],
        correct: 0,
        explanation: 'Mesmo com dez empresas, a carteira permanece exposta ao setor financeiro. Fatores que afetem esse segmento podem atingir várias posições ao mesmo tempo.',
      ),
      ModuleLessonData(
        title: 'Entendendo a correlação entre ativos',
        duration: '9 min',
        sections: [
          {
            'heading': '1. O que é correlação?',
            'body': 'Correlação é uma medida estatística que indica como dois ativos variaram em conjunto em determinado período. Uma correlação positiva indica tendência de movimentos na mesma direção; uma negativa indica tendência de movimentos opostos; e uma correlação próxima de zero indica pouca relação linear observada.',
          },
          {
            'heading': '2. Correlação não é garantia',
            'body': 'A correlação histórica não determina o comportamento futuro. Em momentos de crise, ativos que antes apresentavam movimentos diferentes podem passar a cair simultaneamente. Por isso, a análise deve considerar períodos, cenários econômicos e características dos investimentos.',
          },
          {
            'heading': '3. Aplicação na carteira',
            'body': 'Combinar ativos com fontes de risco e comportamentos diferentes pode ajudar a suavizar as oscilações da carteira. O investidor deve observar não apenas a correlação, mas também volatilidade, liquidez, qualidade dos emissores e compatibilidade com seus objetivos.',
          },
        ],
        question: 'O que significa uma correlação negativa entre dois ativos?',
        answers: [
          'Que ambos sempre apresentam prejuízo.',
          'Que tendem a variar em direções opostas no período analisado.',
          'Que possuem exatamente o mesmo retorno.',
          'Que não apresentam risco de mercado.',
        ],
        correct: 1,
        explanation: 'Correlação negativa indica uma tendência de movimentos em direções opostas no período observado. Isso não é uma garantia de comportamento futuro.',
      ),
      ModuleLessonData(
        title: 'Concentração e alocação de recursos',
        duration: '9 min',
        sections: [
          {
            'heading': '1. O que é alocação?',
            'body': 'Alocação é a distribuição do patrimônio entre classes e investimentos. Uma carteira pode, por exemplo, dividir recursos entre renda fixa, ações e fundos imobiliários. Os percentuais devem refletir objetivos, prazo, necessidade de liquidez e capacidade de suportar perdas.',
          },
          {
            'heading': '2. Identificando concentração',
            'body': 'A concentração pode ocorrer em um único ativo, empresa, setor, emissor, indexador ou país. Também pode existir exposição indireta: dois fundos diferentes podem possuir posições semelhantes. Observar a carteira consolidada ajuda a identificar riscos que não aparecem ao analisar cada investimento isoladamente.',
          },
          {
            'heading': '3. Definindo limites coerentes',
            'body': 'Uma política de alocação pode estabelecer limites máximos por ativo, setor ou classe. Esses limites funcionam como critérios de controle, não como regras universais. Uma posição maior pode aumentar o impacto de um evento negativo, por isso os limites precisam considerar o perfil e os objetivos do investidor.',
          },
        ],
        question: 'O que caracteriza uma carteira concentrada?',
        answers: [
          'A distribuição dos recursos entre riscos independentes.',
          'A exposição excessiva a poucos ativos ou fatores de risco.',
          'A presença obrigatória de renda fixa e renda variável.',
          'A revisão periódica dos percentuais investidos.',
        ],
        correct: 1,
        explanation: 'A concentração ocorre quando uma parcela relevante do patrimônio depende de poucos ativos, emissores, setores ou fatores de risco.',
      ),
      ModuleLessonData(
        title: 'Montando e revisando uma carteira',
        duration: '10 min',
        sections: [
          {
            'heading': '1. Comece pelos objetivos',
            'body': 'Antes de escolher ativos, defina para que o dinheiro será utilizado e em quanto tempo. Recursos destinados a objetivos próximos geralmente exigem maior atenção à liquidez e à preservação do capital. Objetivos distantes podem permitir exposição a oscilações maiores, desde que compatíveis com a capacidade de assumir riscos.',
          },
          {
            'heading': '2. Rebalanceamento',
            'body': 'Com o passar do tempo, os ativos apresentam desempenhos diferentes e os percentuais da carteira mudam. Rebalancear significa avaliar e ajustar a distribuição para aproximá-la novamente da alocação planejada. Isso pode envolver novos aportes ou vendas, considerando custos, impostos e condições do mercado.',
          },
          {
            'heading': '3. Acompanhamento disciplinado',
            'body': 'Uma revisão periódica deve verificar objetivos, riscos, liquidez, concentração e mudanças na situação financeira. Evite alterar a carteira apenas por notícias ou oscilações de curto prazo. Registre os motivos das decisões e avalie se cada investimento continua cumprindo a função planejada.',
          },
        ],
        question: 'Qual é a finalidade do rebalanceamento de uma carteira?',
        answers: [
          'Garantir que todos os ativos tenham o mesmo rendimento.',
          'Ajustar a carteira para recuperar a alocação planejada.',
          'Eliminar a necessidade de acompanhar os investimentos.',
          'Substituir automaticamente todos os ativos que caíram.',
        ],
        correct: 1,
        explanation: 'O rebalanceamento busca ajustar os pesos dos investimentos para manter a estratégia de alocação definida, considerando custos, impostos e condições do mercado.',
      ),
    ],
    8: [
      ModuleLessonData(
        title: 'O que são ações e como funcionam',
        duration: '8 min',
        sections: [
          {
            'title': '1. O que é uma ação?',
            'body': 'Uma ação representa uma parcela do capital social de uma empresa. Quem compra torna-se acionista e participa economicamente dos resultados e riscos do negócio. Isso não significa controlar a empresa nem ter lucro garantido.',
          },
          {
            'title': '2. Como ocorre o retorno?',
            'body': 'O retorno pode vir da valorização da ação ou de proventos distribuídos pela companhia. O preço também pode cair, causando perdas. Em situações extremas, o investidor pode perder todo o capital aplicado.',
          },
          {
            'title': '3. Exemplo prático',
            'body': 'Imagine a compra de 20 ações por R\$ 25 cada: investimento de R\$ 500. Se a cotação chegar a R\$ 30, a posição valerá R\$ 600. Se cair para R\$ 20, valerá R\$ 400, antes de custos e tributos.',
          },
        ],
        question: 'O que representa uma ação?',
        answers: [
          'Um empréstimo obrigatório ao governo.',
          'Uma parcela do capital social de uma empresa.',
          'Um investimento com rendimento fixo garantido.',
          'Um título sem variação de preço.',
        ],
        correct: 1,
        explanation: 'A ação representa uma fração do capital de uma sociedade por ações. Seu preço varia conforme resultados, expectativas, condições econômicas e oferta e demanda.',
      ),
      ModuleLessonData(
        title: 'A bolsa de valores e o papel da B3',
        duration: '8 min',
        sections: [
          {
            'title': '1. O que é a bolsa?',
            'body': 'A bolsa é um ambiente organizado no qual investidores negociam valores mobiliários, como ações e cotas de fundos. Ela estabelece regras e oferece infraestrutura para aproximar compradores e vendedores.',
          },
          {
            'title': '2. Conhecendo a B3',
            'body': 'A B3 é a infraestrutura do mercado financeiro brasileiro. Atua em atividades de negociação, registro, compensação, liquidação e depósito centralizado de diferentes instrumentos financeiros.',
          },
          {
            'title': '3. Como uma ordem é executada?',
            'body': 'O investidor envia uma ordem por meio de uma instituição intermediária, como uma corretora. A ordem informa ativo, quantidade e condições de preço. Sua execução depende de uma ordem compatível no mercado.',
          },
        ],
        question: 'Qual é uma das funções da B3?',
        answers: [
          'Garantir lucro aos investidores.',
          'Definir quanto cada ação deve valorizar.',
          'Oferecer infraestrutura para negociação e pós-negociação.',
          'Escolher ações para cada investidor.',
        ],
        correct: 2,
        explanation: 'A B3 oferece infraestrutura para negociação, registro, compensação, liquidação e depósito centralizado, conforme as regras aplicáveis.',
      ),
      ModuleLessonData(
        title: 'Códigos de negociação e tipos de ações',
        duration: '7 min',
        sections: [
          {
            'title': '1. Como identificar uma ação?',
            'body': 'Os ativos negociados na bolsa possuem códigos chamados tickers. No Brasil, eles geralmente combinam letras relacionadas à empresa com números que identificam a classe ou modalidade do ativo.',
          },
          {
            'title': '2. Ordinárias e preferenciais',
            'body': 'Ações ordinárias, geralmente terminadas em 3, conferem direitos de voto conforme a legislação e o estatuto. Preferenciais, frequentemente terminadas em 4, podem oferecer preferências econômicas, conforme sua emissão.',
          },
          {
            'title': '3. Cuidados na negociação',
            'body': 'Uma empresa pode ter mais de uma classe de ação. Antes de negociar, confira o ticker, os direitos, a liquidez e os documentos oficiais da companhia.',
          },
        ],
        question: 'Qual característica está normalmente associada às ações ordinárias?',
        answers: [
          'Direito de voto, conforme a legislação e o estatuto.',
          'Rentabilidade fixa mensal.',
          'Proteção integral contra perdas.',
          'Dividendos obrigatórios todos os meses.',
        ],
        correct: 0,
        explanation: 'As ações ordinárias normalmente conferem direito de voto, respeitadas as regras legais e estatutárias. Não garantem rendimento ou dividendos.',
      ),
      ModuleLessonData(
        title: 'Dividendos e outros proventos',
        duration: '9 min',
        sections: [
          {
            'title': '1. O que são dividendos?',
            'body': 'Dividendos são parcelas do lucro distribuídas aos acionistas conforme a legislação, o estatuto e as deliberações da companhia. A distribuição depende dos resultados e não é uma renda garantida ou necessariamente mensal.',
          },
          {
            'title': '2. Outros proventos',
            'body': 'Empresas também podem distribuir juros sobre capital próprio, quando aplicável, ou realizar bonificações e outras operações societárias. Cada modalidade possui regras e tratamento tributário próprios.',
          },
          {
            'title': '3. Datas importantes',
            'body': 'Comunicados podem informar data de declaração, data-com, data-ex e pagamento. A data-com define quem tem direito ao provento. Na data-ex, a negociação ocorre sem o direito anunciado. Consulte os comunicados oficiais.',
          },
        ],
        question: 'O recebimento de dividendos é garantido todos os meses?',
        answers: [
          'Sim, toda empresa paga mensalmente.',
          'Sim, desde que a ação seja ordinária.',
          'Não. Depende dos resultados e das deliberações da companhia.',
          'Não, porque ações nunca distribuem valores.',
        ],
        correct: 2,
        explanation: 'Dividendos não são garantidos nem possuem frequência universal. Dependem dos resultados, das regras da empresa e das deliberações aplicáveis.',
      ),
      ModuleLessonData(
        title: 'Valorização, preço e valor da empresa',
        duration: '9 min',
        sections: [
          {
            'title': '1. Preço não é valor',
            'body': 'Preço é a cotação pela qual uma ação pode ser negociada em determinado momento. Valor econômico é uma estimativa baseada em geração de caixa, perspectivas, riscos, endividamento e outros fatores.',
          },
          {
            'title': '2. O que movimenta as cotações?',
            'body': 'Resultados, juros, inflação, câmbio, concorrência, decisões regulatórias e expectativas podem influenciar os preços. A cotação pode oscilar mesmo quando os resultados da empresa não mudam imediatamente.',
          },
          {
            'title': '3. Exemplo de valorização',
            'body': 'Uma ação comprada por R\$ 18 e negociada depois a R\$ 22 valorizou R\$ 4, aproximadamente 22,22% sobre o preço de compra, antes de custos e tributos. A valorização passada não garante ganhos futuros.',
          },
        ],
        question: 'Qual afirmação diferencia corretamente preço e valor?',
        answers: [
          'Preço e valor são sempre idênticos.',
          'Preço é a cotação de mercado; valor é uma estimativa econômica baseada em análise.',
          'Valor é definido exclusivamente pelo último dividendo.',
          'Preço só muda quando a empresa distribui lucros.',
        ],
        correct: 1,
        explanation: 'A cotação é observável no mercado, enquanto o valor econômico é estimado por métodos de análise e envolve premissas e incertezas.',
      ),
      ModuleLessonData(
        title: 'Como começar a estudar uma empresa',
        duration: '10 min',
        sections: [
          {
            'title': '1. Conheça o negócio',
            'body': 'Entenda o que a empresa vende, quem são seus clientes, como gera receita, quem são seus concorrentes e quais fatores podem ameaçar sua atividade.',
          },
          {
            'title': '2. Observe informações financeiras',
            'body': 'Estude receita, lucro ou prejuízo, geração de caixa, endividamento, margens e evolução histórica. Compare períodos equivalentes e empresas do mesmo setor. Um indicador isolado não é suficiente.',
          },
          {
            'title': '3. Use fontes oficiais',
            'body': 'Consulte demonstrações financeiras, fatos relevantes e comunicados divulgados pela companhia e pelos canais oficiais da CVM e da B3. Registre sua tese, os riscos e os motivos para reavaliar a decisão.',
          },
        ],
        question: 'Qual é uma boa prática ao estudar uma empresa?',
        answers: [
          'Comprar apenas porque o preço caiu.',
          'Considerar somente comentários em redes sociais.',
          'Analisar negócio, resultados, caixa, dívidas e riscos usando fontes confiáveis.',
          'Ignorar comunicados oficiais.',
        ],
        correct: 2,
        explanation: 'Uma análise consistente combina entendimento do negócio, dados financeiros, riscos e fontes oficiais. Nenhum indicador isolado substitui essa avaliação.',
      ),
    ],
    9: [
      ModuleLessonData(
        title: 'O que são fundos imobiliários',
        duration: '8 min',
        sections: [
          {
            'title': '1. Conceito de FII',
            'body': 'Um Fundo de Investimento Imobiliário reúne recursos de diversos investidores para aplicar em empreendimentos imobiliários ou em ativos ligados ao setor. O investidor compra cotas do fundo e participa dos resultados conforme as regras do regulamento.',
          },
          {
            'title': '2. Como funciona a participação',
            'body': 'O patrimônio do fundo é administrado por prestadores de serviços especializados. O cotista não escolhe diretamente cada imóvel nem possui propriedade individual de uma sala ou prédio. Sua participação é representada pelas cotas.',
          },
          {
            'title': '3. Negociação das cotas',
            'body': 'Muitos FIIs têm cotas negociadas na bolsa. O preço varia conforme oferta, demanda, qualidade dos ativos, expectativas, juros e riscos. A negociação pode apresentar baixa liquidez e diferenças entre preço e valor patrimonial.',
          },
        ],
        question: 'O que o investidor adquire ao investir em um FII?',
        answers: [
          'A propriedade individual de um imóvel específico.',
          'Cotas de participação em um fundo imobiliário.',
          'Um título público com taxa garantida.',
          'Uma obrigação de aluguel mensal.',
        ],
        correct: 1,
        explanation: 'O investidor adquire cotas do fundo. Elas representam participação no patrimônio e nos resultados, conforme o regulamento, sem conferir propriedade individual direta dos imóveis.',
      ),
      ModuleLessonData(
        title: 'FIIs de tijolo: imóveis físicos',
        duration: '9 min',
        sections: [
          {
            'title': '1. Como funcionam',
            'body': 'FIIs de tijolo investem principalmente em imóveis físicos, como galpões logísticos, escritórios, shopping centers, hospitais e imóveis de varejo. A receita pode vir de aluguéis e de outras atividades previstas na estratégia do fundo.',
          },
          {
            'title': '2. Ocupação e contratos',
            'body': 'A renda depende de fatores como ocupação, qualidade dos inquilinos, condições dos contratos, localização, despesas e capacidade de cobrança. Vacância é a parcela do espaço disponível que não está alugada e pode reduzir a receita.',
          },
          {
            'title': '3. Riscos imobiliários',
            'body': 'Imóveis podem perder valor, ficar desocupados, exigir reformas ou enfrentar dificuldades de locação. Concentração em poucos imóveis ou locatários aumenta a exposição a eventos específicos.',
          },
        ],
        question: 'O que significa vacância em um FII de tijolo?',
        answers: [
          'A valorização automática dos imóveis.',
          'A quantidade de cotas negociadas na bolsa.',
          'A parcela dos imóveis ou espaços que está desocupada.',
          'A taxa de administração do fundo.',
        ],
        correct: 2,
        explanation: 'Vacância representa espaços disponíveis e não ocupados. Ela pode reduzir a receita de aluguel e afetar os resultados distribuíveis do fundo.',
      ),
      ModuleLessonData(
        title: 'FIIs de papel e recebíveis imobiliários',
        duration: '9 min',
        sections: [
          {
            'title': '1. O que são FIIs de papel',
            'body': 'FIIs de papel investem principalmente em títulos e recebíveis ligados ao mercado imobiliário, como Certificados de Recebíveis Imobiliários (CRIs) e outros instrumentos permitidos pelo regulamento.',
          },
          {
            'title': '2. De onde vem a receita',
            'body': 'Os rendimentos podem decorrer dos juros e atualizações monetárias dos títulos da carteira. A remuneração pode estar vinculada a índices como inflação ou taxas de juros, conforme as condições de cada operação.',
          },
          {
            'title': '3. Riscos de crédito e mercado',
            'body': 'O pagamento depende da capacidade dos devedores e das garantias envolvidas. Inadimplência, renegociação, concentração, mudanças nos juros e oscilações de preços podem afetar o patrimônio e os rendimentos.',
          },
        ],
        question: 'Qual risco merece atenção especial em um FII de papel?',
        answers: [
          'Risco de crédito dos devedores dos recebíveis.',
          'Risco de vacância de lojas do próprio cotista.',
          'Garantia de que todos os títulos serão pagos.',
          'Ausência de oscilação no valor das cotas.',
        ],
        correct: 0,
        explanation: 'O risco de crédito envolve a possibilidade de os devedores não honrarem suas obrigações. A análise também deve considerar garantias, concentração e condições dos títulos.',
      ),
      ModuleLessonData(
        title: 'Rendimentos e distribuição aos cotistas',
        duration: '8 min',
        sections: [
          {
            'title': '1. De onde vêm os rendimentos',
            'body': 'Os resultados de um FII podem vir de aluguéis, juros de títulos, ganhos com operações e outras receitas da carteira. O valor disponível para distribuição depende dos resultados, despesas, regras legais e decisões de gestão.',
          },
          {
            'title': '2. Distribuição não é garantia',
            'body': 'A frequência e o valor dos rendimentos podem variar. Um pagamento elevado em determinado período não significa que será repetido. Reservas, receitas extraordinárias e eventos não recorrentes também podem influenciar distribuições.',
          },
          {
            'title': '3. Data de referência e análise',
            'body': 'Comunicados do fundo informam os valores, datas de referência e pagamento. O investidor deve observar a origem dos rendimentos e avaliar a sustentabilidade da geração de caixa, em vez de olhar apenas o valor distribuído.',
          },
        ],
        question: 'Qual afirmação sobre os rendimentos de FIIs é correta?',
        answers: [
          'São sempre fixos e garantidos.',
          'A distribuição depende dos resultados e das regras aplicáveis ao fundo.',
          'Todos os fundos pagam o mesmo valor por cota.',
          'O rendimento mensal elimina o risco de perda.',
        ],
        correct: 1,
        explanation: 'Os rendimentos dependem dos resultados e das regras do fundo. Não são garantidos e podem variar ao longo do tempo.',
      ),
      ModuleLessonData(
        title: 'Indicadores para analisar um FII',
        duration: '10 min',
        sections: [
          {
            'title': '1. Valor patrimonial e preço',
            'body': 'O valor patrimonial por cota representa uma referência contábil do patrimônio líquido dividido pelo número de cotas. Comparar preço de mercado e valor patrimonial pode ajudar na análise, mas não determina sozinho se uma cota está barata ou cara.',
          },
          {
            'title': '2. Indicadores de renda',
            'body': 'O dividend yield relaciona os rendimentos distribuídos em determinado período ao preço da cota. É importante observar o período utilizado, eventos extraordinários e a possibilidade de redução futura dos pagamentos.',
          },
          {
            'title': '3. Qualidade da carteira',
            'body': 'Avalie localização e estado dos imóveis, vacância, concentração de inquilinos, qualidade de crédito, garantias, diversificação, endividamento, taxas e experiência da gestão. Compare fundos de estratégias semelhantes.',
          },
        ],
        question:
            'Por que o dividend yield não deve ser analisado isoladamente?',
        answers: [
          'Porque não existe relação entre rendimento e preço.',
          'Porque sempre representa o rendimento futuro garantido.',
          'Porque pode refletir pagamentos extraordinários e não mostrar a sustentabilidade da renda.',
          'Porque só pode ser usado em ações.',
        ],
        correct: 2,
        explanation: 'O dividend yield é um indicador histórico ou referente a um período. Ele não garante pagamentos futuros e precisa ser interpretado junto com a qualidade dos ativos e dos resultados.',
      ),
      ModuleLessonData(
        title: 'Como montar uma análise de FIIs',
        duration: '10 min',
        sections: [
          {
            'title': '1. Entenda a estratégia',
            'body': 'Identifique se o fundo investe em imóveis, recebíveis ou outras estratégias. Leia o regulamento e os relatórios gerenciais para entender objetivos, limites, riscos e critérios de gestão.',
          },
          {
            'title': '2. Examine documentos e riscos',
            'body': 'Consulte relatórios, demonstrações financeiras, fatos relevantes, composição da carteira, contratos, inadimplência, vacância e concentração. Verifique também liquidez das cotas, custos e possíveis conflitos de interesse.',
          },
          {
            'title': '3. Compare com seus objetivos',
            'body': 'Considere prazo, tolerância a perdas, necessidade de liquidez e diversificação da carteira. Não escolha um fundo apenas pelo maior rendimento recente. Registre os motivos da análise e revise-os quando surgirem informações relevantes.',
          },
        ],
        question: 'Qual é uma abordagem adequada para avaliar um FII?',
        answers: [
          'Escolher sempre o fundo com maior rendimento recente.',
          'Ignorar relatórios e analisar somente o preço da cota.',
          'Avaliar estratégia, carteira, gestão, riscos, custos e documentos oficiais.',
          'Considerar que imóveis nunca perdem valor.',
        ],
        correct: 2,
        explanation: 'Uma análise completa considera a estratégia, os ativos, a gestão, os riscos, os custos e os documentos oficiais. Rendimentos passados não garantem resultados futuros.',
      ),
    ],
    10: [
      ModuleLessonData(
        title: 'O poder dos juros compostos',
        duration: '9 min',
        sections: [
          {
            'title': '1. O que são juros compostos',
            'body': 'Juros compostos são calculados sobre o valor inicial acrescido dos rendimentos acumulados anteriormente. Com o passar do tempo, os rendimentos também passam a produzir novos rendimentos. Esse efeito é conhecido como juros sobre juros.',
          },
          {
            'title': '2. O efeito do tempo',
            'body': 'Quanto maior o prazo, maior pode ser o efeito da capitalização composta. O crescimento não acontece necessariamente em linha reta: os resultados podem acelerar ao longo do tempo, desde que os rendimentos sejam positivos e reinvestidos.',
          },
          {
            'title': '3. Rentabilidade e realidade',
            'body': 'A taxa de retorno influencia o resultado, mas não é garantida. Investimentos podem apresentar perdas, oscilações, impostos e custos. Simulações são ferramentas de planejamento, não promessas de ganhos futuros.',
          },
        ],
        question: 'Qual característica define os juros compostos?',
        answers: [
          'Os juros são calculados somente sobre o valor inicial.',
          'Os rendimentos acumulados também passam a produzir novos rendimentos.',
          'O investimento nunca apresenta perdas.',
          'A rentabilidade é sempre fixa e garantida.',
        ],
        correct: 1,
        explanation: 'Nos juros compostos, os rendimentos acumulados são incorporados à base de cálculo dos períodos seguintes. Esse efeito pode ampliar o crescimento ao longo do tempo, mas não elimina os riscos dos investimentos.',
      ),
      ModuleLessonData(
        title: 'A importância dos aportes regulares',
        duration: '9 min',
        sections: [
          {
            'title': '1. Construindo o hábito de investir',
            'body': 'Aportes são valores adicionados periodicamente aos investimentos. Investir uma quantia compatível com o orçamento, de maneira consistente, pode ajudar a construir patrimônio ao longo dos anos.',
          },
          {
            'title': '2. Regularidade e planejamento',
            'body': 'Uma estratégia de aportes precisa considerar renda, despesas, dívidas e reserva de emergência. É melhor estabelecer um valor sustentável do que assumir compromissos que prejudiquem as finanças pessoais.',
          },
          {
            'title': '3. Aportes e crescimento',
            'body': 'Cada novo aporte aumenta o capital investido e pode gerar rendimentos futuros. O resultado depende do valor, da frequência, do prazo, da rentabilidade efetiva e dos custos envolvidos.',
          },
        ],
        question: 'Qual é uma boa prática para realizar aportes?',
        answers: [
          'Investir valores que comprometam todas as despesas essenciais.',
          'Aportar somente quando o mercado estiver em alta.',
          'Definir uma quantia sustentável e compatível com o orçamento.',
          'Contrair dívidas para aumentar os investimentos.',
        ],
        correct: 2,
        explanation: 'A regularidade precisa ser sustentável. O investidor deve respeitar seu orçamento, manter recursos para emergências e evitar comprometer despesas essenciais.',
      ),
      ModuleLessonData(
        title: 'Reinvestimento e crescimento do patrimônio',
        duration: '9 min',
        sections: [
          {
            'title': '1. O que significa reinvestir',
            'body': 'Reinvestir é utilizar rendimentos recebidos para adquirir novos ativos ou aumentar posições existentes. Em vez de consumir todo o resultado, o investidor direciona parte dele novamente para a carteira.',
          },
          {
            'title': '2. Efeito acumulativo',
            'body': 'Quando os rendimentos são reinvestidos, eles podem contribuir para a geração de novos rendimentos. A combinação entre aportes, reinvestimento e tempo pode favorecer a formação de patrimônio.',
          },
          {
            'title': '3. Cuidados na decisão',
            'body': 'Reinvestir não significa comprar automaticamente o mesmo ativo. É importante avaliar riscos, diversificação, custos, objetivos e condições atuais antes de decidir onde aplicar os recursos recebidos.',
          },
        ],
        question:
            'Qual é o principal efeito do reinvestimento dos rendimentos?',
        answers: [
          'Eliminar todos os riscos da carteira.',
          'Aumentar o capital investido, que poderá gerar novos rendimentos.',
          'Garantir valorização mensal dos ativos.',
          'Impedir que os investimentos sofram oscilações.',
        ],
        correct: 1,
        explanation: 'O reinvestimento aumenta o capital aplicado e pode ampliar a geração de rendimentos futuros. Porém, os resultados dependem do desempenho dos ativos e não são garantidos.',
      ),
      ModuleLessonData(
        title: 'Inflação e poder de compra',
        duration: '9 min',
        sections: [
          {
            'title': '1. O que é inflação',
            'body': 'Inflação é o aumento generalizado dos preços de bens e serviços ao longo do tempo. Quando os preços sobem, a mesma quantia de dinheiro tende a comprar menos produtos e serviços.',
          },
          {
            'title': '2. Rentabilidade nominal e real',
            'body': 'Rentabilidade nominal é o percentual de ganho informado antes de descontar a inflação. Rentabilidade real considera a perda do poder de compra provocada pela inflação. Um investimento pode apresentar ganho nominal e, ainda assim, ter ganho real pequeno ou negativo.',
          },
          {
            'title': '3. Preservação do patrimônio',
            'body': 'Ao planejar investimentos de longo prazo, é importante considerar inflação, impostos e custos. Comparar alternativas apenas pelo percentual nominal pode levar a conclusões equivocadas sobre o crescimento real do patrimônio.',
          },
        ],
        question: 'O que representa a rentabilidade real?',
        answers: [
          'O retorno antes de considerar a inflação.',
          'O valor total depositado pelo investidor.',
          'O retorno considerado após o efeito da inflação.',
          'A taxa de rendimento prometida por qualquer banco.',
        ],
        correct: 2,
        explanation: 'A rentabilidade real considera o efeito da inflação sobre o retorno. Ela ajuda a avaliar se o investimento efetivamente aumentou o poder de compra do patrimônio.',
      ),
      ModuleLessonData(
        title: 'Planejamento financeiro de longo prazo',
        duration: '10 min',
        sections: [
          {
            'title': '1. Transformando objetivos em metas',
            'body': 'Um planejamento começa com objetivos claros, como comprar um imóvel, financiar a educação, preparar a aposentadoria ou conquistar independência financeira. Cada objetivo precisa de prazo, valor estimado e estratégia compatível.',
          },
          {
            'title': '2. Organização por prazos',
            'body': 'Objetivos de curto, médio e longo prazo exigem diferentes níveis de liquidez e exposição a riscos. Recursos necessários em breve geralmente não devem depender de ativos muito voláteis ou difíceis de vender.',
          },
          {
            'title': '3. Acompanhamento e ajustes',
            'body': 'O planejamento deve ser revisado quando houver mudanças na renda, nas despesas, nos objetivos ou nas condições econômicas. Acompanhar o progresso permite ajustar aportes e alocação sem perder de vista as prioridades.',
          },
        ],
        question: 'Por que separar os investimentos de acordo com os objetivos e prazos?',
        answers: [
          'Porque todos os objetivos exigem o mesmo investimento.',
          'Porque o prazo e a necessidade de liquidez influenciam os riscos adequados.',
          'Porque investimentos de longo prazo nunca apresentam perdas.',
          'Porque assim não é necessário acompanhar a carteira.',
        ],
        correct: 1,
        explanation: 'O prazo e a necessidade de acesso ao dinheiro influenciam a escolha dos investimentos. Separar objetivos ajuda a evitar que recursos necessários em breve fiquem expostos a riscos incompatíveis.',
      ),
      ModuleLessonData(
        title: 'Independência financeira e construção de patrimônio',
        duration: '10 min',
        sections: [
          {
            'title': '1. O conceito de independência financeira',
            'body': 'Independência financeira é a condição em que os recursos e rendimentos de um patrimônio conseguem sustentar as despesas de uma pessoa, de acordo com seu padrão de vida e planejamento. O conceito depende de renda, gastos, prazo e segurança financeira.',
          },
          {
            'title': '2. Estimando a necessidade de patrimônio',
            'body': 'Uma estimativa precisa considerar as despesas anuais, a inflação, os impostos, os custos e a sustentabilidade das retiradas. Não existe uma taxa de retirada universal que seja segura para todas as pessoas e todos os cenários.',
          },
          {
            'title': '3. Preservação e revisão da estratégia',
            'body': 'Construir patrimônio envolve acumular recursos, diversificar, controlar riscos e revisar a estratégia. Na fase de utilização do patrimônio, é importante equilibrar retiradas e preservação do capital, considerando que os mercados podem passar por períodos negativos.',
          },
        ],
        question: 'Qual abordagem é mais adequada para buscar independência financeira?',
        answers: [
          'Contar com uma rentabilidade elevada e garantida.',
          'Investir todo o patrimônio em um único ativo.',
          'Planejar despesas, prazo, diversificação, riscos e retiradas sustentáveis.',
          'Ignorar a inflação porque ela não afeta o patrimônio.',
        ],
        correct: 2,
        explanation: 'A independência financeira exige planejamento realista, controle de despesas, diversificação e atenção aos riscos. Rentabilidade e retiradas não são garantidas, por isso a estratégia precisa ser revisada ao longo do tempo.',
      ),
    ],
  };

  static const Map<int, List<BossQuestion>> bossQuestions = {
    7: [
      BossQuestion(
        question: "Qual é a principal finalidade da diversificação?",
        answers: [
          "Garantir lucro em qualquer cenário.",
          "Reduzir a concentração de riscos específicos.",
          "Eliminar as oscilações do mercado.",
          "Obter sempre a maior rentabilidade possível.",
        ],
        correctAnswer: 1,
        explanation: "A diversificação distribui os recursos entre diferentes investimentos e reduz a dependência de um único ativo, mas não elimina os riscos de mercado.",
      ),
      BossQuestion(
        question: "Uma carteira possui ações de várias empresas do mesmo setor. Qual risco permanece?",
        answers: [
          "Nenhum risco, pois existem várias empresas.",
          "Garantia de ganhos simultâneos.",
          "Concentração setorial.",
          "Ausência de volatilidade.",
        ],
        correctAnswer: 2,
        explanation: "Empresas do mesmo setor podem ser afetadas pelos mesmos fatores econômicos. Por isso, a carteira pode continuar concentrada.",
      ),
      BossQuestion(
        question: "O que indica uma correlação negativa entre dois ativos?",
        answers: [
          "Tendência de movimentos em direções opostas no período analisado.",
          "Rentabilidade exatamente igual.",
          "Ausência completa de riscos.",
          "Garantia de que um ativo sempre compensará a perda do outro.",
        ],
        correctAnswer: 0,
        explanation: "Correlação negativa indica movimentos historicamente opostos, mas não garante que esse comportamento continuará no futuro.",
      ),
      BossQuestion(
        question: "Qual é o objetivo do rebalanceamento?",
        answers: [
          "Vender obrigatoriamente todos os ativos valorizados.",
          "Buscar a maior rentabilidade de curto prazo.",
          "Manter todos os investimentos com o mesmo peso.",
          "Ajustar a carteira para aproximá-la da alocação planejada.",
        ],
        correctAnswer: 3,
        explanation: "O rebalanceamento ajusta os pesos dos investimentos para manter a estratégia definida, considerando custos, impostos e condições do mercado.",
      ),
    ],
    8: [
      BossQuestion(
        question: 'O que representa uma ação?',
        answers: [
          'Um empréstimo com rendimento sempre fixo.',
          'Uma participação no capital social de uma empresa.',
          'Um título público emitido pelo governo.',
          'Uma aplicação sem risco de mercado.',
        ],
        correctAnswer: 1,
        explanation: 'A ação representa uma fração do capital social de uma empresa. Quem compra ações torna-se acionista e fica exposto aos resultados e riscos do negócio.',
      ),
      BossQuestion(
        question: 'Qual é o papel da B3 no mercado brasileiro?',
        answers: [
          'Garantir lucro aos investidores.',
          'Definir o preço futuro de todas as ações.',
          'Administrar exclusivamente os fundos imobiliários.',
          'Oferecer infraestrutura para negociação, registro e liquidação de operações.',
        ],
        correctAnswer: 3,
        explanation: 'A B3 oferece infraestrutura para o mercado financeiro e de capitais, incluindo negociação, registro, compensação, liquidação e depósito de ativos.',
      ),
      BossQuestion(
        question: 'O que são dividendos?',
        answers: [
          'Uma parcela do lucro distribuída aos acionistas, conforme as regras aplicáveis.',
          'Uma taxa obrigatória cobrada pela bolsa.',
          'Um valor que toda empresa paga mensalmente.',
          'Uma garantia de valorização das ações.',
        ],
        correctAnswer: 0,
        explanation: 'Dividendos são uma forma de distribuição de resultados aos acionistas. Nem todas as empresas distribuem dividendos e os valores podem variar.',
      ),
      BossQuestion(
        question: 'Qual atitude é adequada antes de investir em ações?',
        answers: [
          'Comprar somente ações que subiram no último pregão.',
          'Escolher uma empresa apenas pelo preço baixo da ação.',
          'Estudar o negócio, os resultados, a situação financeira e os riscos.',
          'Investir todo o patrimônio em uma única empresa.',
        ],
        correctAnswer: 2,
        explanation: 'A análise de uma empresa deve considerar seu negócio, resultados, endividamento, perspectivas, governança, preço e riscos. O preço isolado da ação não determina sua qualidade.',
      ),
    ],
    9: [
      BossQuestion(
        question: 'O que o investidor adquire ao comprar cotas de um FII?',
        answers: [
          'A propriedade individual de um imóvel do fundo.',
          'Um aluguel mensal garantido.',
          'Cotas que representam participação no patrimônio e nos resultados do fundo.',
          'Um título público sem oscilação de preço.',
        ],
        correctAnswer: 2,
        explanation: 'As cotas representam participação no fundo imobiliário. Elas não conferem propriedade individual direta sobre um imóvel específico.',
      ),
      BossQuestion(
        question: 'Qual característica está associada aos FIIs de tijolo?',
        answers: [
          'Investimento principalmente em imóveis físicos.',
          'Investimento exclusivo em ações de bancos.',
          'Ausência de risco de vacância.',
          'Garantia de valorização dos imóveis.',
        ],
        correctAnswer: 0,
        explanation: 'FIIs de tijolo investem principalmente em imóveis físicos, como galpões, escritórios e shopping centers. Vacância e condições dos imóveis podem afetar seus resultados.',
      ),
      BossQuestion(
        question: 'Qual risco é especialmente relevante para FIIs de papel?',
        answers: [
          'A vacância de lojas pertencentes ao cotista.',
          'A impossibilidade de os juros variarem.',
          'A garantia de pagamento de todos os recebíveis.',
          'O risco de crédito dos devedores dos títulos e recebíveis.',
        ],
        correctAnswer: 3,
        explanation: 'FIIs de papel podem estar expostos ao risco de crédito, ou seja, à possibilidade de os devedores não honrarem suas obrigações.',
      ),
      BossQuestion(
        question: 'Por que o dividend yield de um FII não deve ser analisado isoladamente?',
        answers: [
          'Porque representa sempre o rendimento futuro garantido.',
          'Porque pode refletir pagamentos extraordinários e não demonstrar a sustentabilidade dos rendimentos.',
          'Porque não possui relação com os rendimentos distribuídos.',
          'Porque elimina a necessidade de analisar os imóveis e recebíveis.',
        ],
        correctAnswer: 1,
        explanation: 'O dividend yield considera rendimentos de determinado período em relação ao preço da cota. Ele não garante pagamentos futuros e deve ser analisado junto com a qualidade dos ativos e dos resultados.',
      ),
    ],
    10: [
      BossQuestion(
        question: 'Qual é o efeito dos juros compostos ao longo do tempo?',
        answers: [
          'Os rendimentos acumulados também podem produzir novos rendimentos.',
          'O investimento deixa de apresentar riscos.',
          'Os juros são calculados apenas sobre o valor inicial.',
          'A rentabilidade torna-se obrigatoriamente fixa.',
        ],
        correctAnswer: 0,
        explanation: 'Nos juros compostos, os rendimentos acumulados são incorporados ao capital e podem gerar novos rendimentos nos períodos seguintes.',
      ),
      BossQuestion(
        question:
            'Qual é uma estratégia adequada para realizar aportes regulares?',
        answers: [
          'Investir mesmo que falte dinheiro para despesas essenciais.',
          'Contrair empréstimos para manter os aportes.',
          'Definir valores sustentáveis de acordo com o orçamento e os objetivos.',
          'Aportar somente quando todos os ativos estiverem valorizando.',
        ],
        correctAnswer: 2,
        explanation: 'Aportes regulares devem respeitar o orçamento, as despesas essenciais e a reserva de emergência. A consistência precisa ser financeiramente sustentável.',
      ),
      BossQuestion(
        question: 'O que deve ser considerado ao avaliar o crescimento real do patrimônio?',
        answers: [
          'Somente o valor depositado inicialmente.',
          'Apenas a rentabilidade nominal divulgada.',
          'Somente a quantidade de ativos na carteira.',
          'A rentabilidade após considerar inflação, impostos e custos.',
        ],
        correctAnswer: 3,
        explanation: 'A avaliação do crescimento real precisa considerar o efeito da inflação, além de impostos e custos, para estimar a evolução efetiva do poder de compra.',
      ),
      BossQuestion(
        question: 'Qual abordagem é mais adequada para buscar independência financeira?',
        answers: [
          'Depender de uma rentabilidade elevada e garantida.',
          'Planejar despesas, prazo, diversificação, riscos e retiradas sustentáveis.',
          'Concentrar todo o patrimônio em um único investimento.',
          'Ignorar inflação e mudanças nas despesas.',
        ],
        correctAnswer: 1,
        explanation: 'A independência financeira exige planejamento realista, controle de despesas, diversificação e atenção aos riscos. Rendimentos e retiradas não são garantidos.',
      ),
    ],
  };
}
