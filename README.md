# Tech Quiz

## Identificação

- Aluno: João Paulo Silva Carvalho
- Trilha: Desenvolvimento Mobile
- Atividade: Desafio 2
- Modalidade de desenvolvimento: Individual

## Sobre o projeto

O Tech Quiz é um jogo de perguntas e respostas desenvolvido na linguagem Dart, executado diretamente no terminal. O tema escolhido foi tecnologia e programação, com o objetivo de testar os conhecimentos dos jogadores de maneira simples, interativa e divertida.

O jogo possui dez perguntas, divididas em dois níveis de dificuldade, abordando assuntos como linguagens de programação, banco de dados, desenvolvimento web e conhecimentos gerais de informática.

## Funcionalidades

- Identificação do jogador pelo nome.
- Dez perguntas com quatro alternativas cada.
- Validação das respostas digitadas.
- Aceitação de letras maiúsculas e minúsculas.
- Apresentação da alternativa correta em caso de erro.
- Contagem de acertos e cálculo do aproveitamento.
- Mensagens personalizadas conforme o desempenho.
- Seleção de dificuldade: fácil, difícil ou completo.
- Embaralhamento das perguntas.
- Opção de jogar novamente.
- Ranking de jogadores durante a execução do programa.

## Exemplo de pergunta

**Qual linguagem é utilizada no Flutter?**

- A) Java
- B) Python
- C) Dart
- D) PHP

**Resposta correta:** C) Dart.

## Tecnologias e ferramentas utilizadas

- Dart
- Visual Studio Code
- Git
- GitHub

## Como executar o projeto

É necessário possuir o Dart SDK instalado no computador.

Após baixar ou clonar o repositório, abra o terminal na pasta do projeto e execute:

`dart pub get`

Em seguida, execute:

`dart run`

Informe seu nome, escolha o nível de dificuldade e responda às perguntas utilizando as letras A, B, C ou D.

## Organização do projeto

- `bin/tech_quiz.dart`: contém a lógica principal e o funcionamento do jogo.
- `lib/tech_quiz.dart`: contém a lista de perguntas, alternativas, respostas corretas e níveis de dificuldade.
- `test/tech_quiz_test.dart`: contém os testes automatizados.
- `README.md`: contém a documentação do projeto.

## Testes realizados

Durante o desenvolvimento, foram realizados testes manuais para verificar o funcionamento das perguntas, a validação das respostas, a pontuação final e o ranking dos jogadores.

Também foram utilizados os comandos `dart analyze` e `dart test` para verificar o código. A análise não apresentou problemas e os cinco testes automatizados foram aprovados.

## Utilização de inteligência artificial

Durante o desenvolvimento do projeto, utilizei o ChatGPT como ferramenta de apoio para auxiliar na instalação do Dart, na organização do código, na criação das perguntas e na implementação das funcionalidades do jogo.

A proposta foi adaptada para o tema de tecnologia e programação, incluindo níveis de dificuldade, embaralhamento das perguntas, novas partidas e ranking de jogadores.

O desenvolvimento foi realizado por etapas no Visual Studio Code, com a inserção dos códigos nos respectivos arquivos, execução do programa e realização de testes para verificar o funcionamento das funcionalidades. Também foram realizados commits ao longo do desenvolvimento para registrar a evolução do projeto.

## Considerações finais

O desenvolvimento do Tech Quiz possibilitou colocar em prática os conhecimentos sobre listas, funções, estruturas condicionais e estruturas de repetição na linguagem Dart, além de trabalhar com validação de dados, organização de código e controle de versão utilizando Git e GitHub.