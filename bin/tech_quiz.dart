import 'dart:io';
import 'package:tech_quiz/tech_quiz.dart';

// Função para validar a resposta do jogador.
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

// Função para apresentar o desempenho do jogador.
void mostrarResultado(String nome, int acertos, int total) {
  print('\n================================');
  print('        RESULTADO FINAL');
  print('================================');

  print('Jogador: $nome');
  print('Pontuação: $acertos de $total perguntas corretas.');

  double desempenho = acertos / total;

  if (desempenho == 1) {
    print('Parabéns, $nome! Você acertou todas!');
  } else if (desempenho >= 0.7) {
    print('Muito bem, $nome! Excelente desempenho!');
  } else if (desempenho >= 0.5) {
    print('Bom trabalho, $nome! Continue praticando.');
  } else {
    print('Não desanime, $nome! Continue estudando.');
  }

  print('Obrigado por jogar o Tech Quiz!');
}

// Função principal do programa.
void main() {
  print('================================');
  print('           TECH QUIZ');
  print('   Teste seus conhecimentos!');
  print('================================');

  String nome = '';

  // Solicita um nome válido.
  while (nome.isEmpty) {
    stdout.write('Digite seu nome: ');
    nome = (stdin.readLineSync() ?? '').trim();

    if (nome.isEmpty) {
      print('Por favor, informe seu nome.');
    }
  }

  print('\nBem-vindo, $nome!');
  print('Prepare-se para testar seus conhecimentos.');
  print('Escolha uma alternativa: A, B, C ou D.');

  int acertos = 0;

  // Percorre a lista de perguntas.
  for (int i = 0; i < perguntas.length; i++) {
    var pergunta = perguntas[i];

    print('\n--------------------------------');
    print('Pergunta ${i + 1} de ${perguntas.length}');
    print(pergunta['pergunta']);
    print('');

    // Apresenta as alternativas.
    for (var alternativa in pergunta['alternativas']) {
      print(alternativa);
    }

    print('');

    String resposta = lerResposta();

    // Verifica se a resposta está correta.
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

  mostrarResultado(nome, acertos, perguntas.length);
}