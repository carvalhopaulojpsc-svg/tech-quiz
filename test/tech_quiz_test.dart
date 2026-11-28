import 'package:tech_quiz/tech_quiz.dart';
import 'package:test/test.dart';

void main() {
  test('O quiz possui 10 perguntas', () {
    expect(perguntas.length, 10);
  });

  test('Todas as perguntas possuem quatro alternativas', () {
    for (var pergunta in perguntas) {
      expect(pergunta['alternativas'].length, 4);
    }
  });

  test('Todas as perguntas possuem uma resposta valida', () {
    for (var pergunta in perguntas) {
      expect(['A', 'B', 'C', 'D'].contains(pergunta['resposta']), isTrue);

      final alternativas = pergunta['alternativas'] as List;

      expect(
        alternativas
            .where((a) => a.startsWith('${pergunta['resposta']})'))
            .length,
        1,
      );
    }
  });

  test('O nivel facil possui cinco perguntas', () {
    final faceis = perguntas.where((p) => p['dificuldade'] == 'facil');

    expect(faceis.length, 5);
  });

  test('O nivel dificil possui cinco perguntas', () {
    final dificeis = perguntas.where((p) => p['dificuldade'] == 'dificil');

    expect(dificeis.length, 5);
  });
}
