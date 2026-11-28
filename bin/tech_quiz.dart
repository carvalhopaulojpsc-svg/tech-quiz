import 'dart:io';
import 'package:tech_quiz/tech_quiz.dart';

// Armazena as pontuações dos jogadores.
final List<Map<String, dynamic>> ranking = [];

// Valida as respostas.
String lerResposta() {
  while (true) {
    stdout.write('Sua resposta: ');

    String resposta =
        (stdin.readLineSync() ?? '').trim().toUpperCase();

    if (['A', 'B', 'C', 'D'].contains(resposta)) {
      return resposta;
    }

    print('Resposta inválida! Digite A, B, C ou D.');
  }
}

// Permite escolher o nível de dificuldade.
String escolherDificuldade() {
  while (true) {
    print('\nEscolha o nível de dificuldade:');
    print('1 - Fácil (5 perguntas)');
    print('2 - Difícil (5 perguntas)');
    print('3 - Completo (10 perguntas)');

    stdout.write('Sua escolha: ');
    String opcao = (stdin.readLineSync() ?? '').trim();

    if (opcao == '1') {
      return 'facil';
    } else if (opcao == '2') {
      return 'dificil';
    } else if (opcao == '3') {
      return 'completo';
    } else {
      print('Opção inválida! Tente novamente.');
    }
  }
}

// Apresenta o resultado final.
void mostrarResultado(String nome, int acertos, int total) {
  print('\n================================');
  print('        RESULTADO FINAL');
  print('================================');

  print('Jogador: $nome');
  print('Pontuação: $acertos de $total perguntas corretas.');

  double desempenho = acertos / total;

  print('Aproveitamento: ${(desempenho * 100).toStringAsFixed(0)}%');

  if (desempenho == 1) {
    print('Parabéns, $nome! Você acertou todas!');
  } else if (desempenho >= 0.7) {
    print('Muito bem, $nome! Excelente desempenho!');
  } else if (desempenho >= 0.5) {
    print('Bom trabalho, $nome! Continue praticando.');
  } else {
    print('Não desanime, $nome! Continue estudando.');
  }
}

// Apresenta o ranking de jogadores.
void mostrarRanking() {
  ranking.sort((a, b) {
    int comparacao =
        b['percentual'].compareTo(a['percentual']);

    if (comparacao == 0) {
      return b['acertos'].compareTo(a['acertos']);
    }

    return comparacao;
  });

  print('\n================================');
  print('       RANKING DE JOGADORES');
  print('================================');

  for (int i = 0; i < ranking.length; i++) {
    var jogador = ranking[i];

    print(
      '${i + 1}º - ${jogador['nome']} | '
      '${jogador['acertos']}/${jogador['total']} acertos | '
      '${jogador['percentual'].toStringAsFixed(0)}%',
    );
  }
}

// Controla uma partida do quiz.
void jogarQuiz() {
  String nome = '';

  while (nome.isEmpty) {
    stdout.write('\nDigite seu nome: ');
    nome = (stdin.readLineSync() ?? '').trim();

    if (nome.isEmpty) {
      print('Por favor, informe seu nome.');
    }
  }

  print('\nBem-vindo, $nome!');
  print('Prepare-se para testar seus conhecimentos.');

  String dificuldade = escolherDificuldade();

  // Seleciona as perguntas conforme a dificuldade.
  List<Map<String, dynamic>> perguntasSelecionadas;

  if (dificuldade == 'completo') {
    perguntasSelecionadas = List.of(perguntas);
  } else {
    perguntasSelecionadas = perguntas
        .where((p) => p['dificuldade'] == dificuldade)
        .toList();
  }

  // Embaralha a ordem das perguntas.
  perguntasSelecionadas.shuffle();

  int acertos = 0;

  // Percorre a lista de perguntas selecionadas.
  for (int i = 0; i < perguntasSelecionadas.length; i++) {
    var pergunta = perguntasSelecionadas[i];

    print('\n--------------------------------');
    print('Pergunta ${i + 1} de ${perguntasSelecionadas.length}');
    print(pergunta['pergunta']);
    print('');

    for (var alternativa in pergunta['alternativas']) {
      print(alternativa);
    }

    print('');

    String resposta = lerResposta();

    if (resposta == pergunta['resposta']) {
      acertos++;
      print('Resposta correta! Parabéns, $nome!');
    } else {
      print('Resposta incorreta!');

      for (var alternativa in pergunta['alternativas']) {
        if (alternativa.startsWith('${pergunta['resposta']})')) {
          print('A resposta correta é: $alternativa');
        }
      }
    }

    print('Pontuação atual: $acertos');
  }

  int total = perguntasSelecionadas.length;

  mostrarResultado(nome, acertos, total);

  // Registra o resultado no ranking.
  ranking.add({
    'nome': nome,
    'acertos': acertos,
    'total': total,
    'percentual': (acertos / total) * 100,
  });

  mostrarRanking();
}

// Pergunta se o jogador deseja jogar novamente.
bool jogarNovamente() {
  while (true) {
    stdout.write('\nDeseja jogar novamente? (S/N): ');

    String opcao =
        (stdin.readLineSync() ?? '').trim().toUpperCase();

    if (opcao == 'S') {
      return true;
    } else if (opcao == 'N') {
      return false;
    }

    print('Opção inválida! Digite S ou N.');
  }
}

// Função principal.
void main() {
  print('================================');
  print('           TECH QUIZ');
  print('   Teste seus conhecimentos!');
  print('================================');

  do {
    jogarQuiz();
  } while (jogarNovamente());

  print('\nObrigado por jogar o Tech Quiz!');
  print('Até a próxima!');
}