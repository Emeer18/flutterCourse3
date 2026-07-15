import 'dart:io';

import '../entities/note.dart';
import '../entities/test_note.dart';
import '../entities/turma.dart';
import '../entities/work_note.dart';

void main() {
  Turma turma = Turma();

  stdout.writeln('Bem vindo ao sistema de alunos e médias.');
  optionsMenu();

  int option = 50;

  while (option != 4) {
    option = int.parse(stdin.readLineSync()!);
    switch (option) {
      case 1:
        int toMenu = 0;
        stdout.writeln(
          'Digite o nome dos alunos para cadastrar e digite 5 para retornar ao menu.',
        );
        while (toMenu != 5) {
          String? name = stdin.readLineSync();
          if (name == '5') {
            toMenu = 5;
            optionsMenu();
          } else {
            turma.cadastrarAluno(name!);
            stdout.writeln(
              'Aluno cadastrado! Digite o nome de outro aluno e dê enter, digite 5 para retornar ao menu.',
            );
          }
        }
        break;
      case 2:
        stdout.writeln('Digite o código do aluno para atribuir as notas.');
        turma.listarAlunos();
        int codAluno = int.parse(stdin.readLineSync()!);
        stdout.writeln('Digite a quantia de notas a serem atribuidas.');
        int quantNotas = int.parse(stdin.readLineSync()!);

        for (int i = 0; i < quantNotas; i++) {
          stdout.writeln('Agora digite a nota ${i + 1}');
          double notaDoAluno = double.parse(stdin.readLineSync()!);

          stdout.writeln('Selecione a opção patra o tipo da nota.');

          stdout.writeln('1 - Test');
          stdout.writeln('2 - Work');
          stdout.writeln('Opção: ');

          String? opcao = stdin.readLineSync();

          switch (opcao) {
            case '1':
              turma.lancarNota(codAluno - 1, TestNote(notaDoAluno, 'Test'));
              break;
            case '2':
              turma.lancarNota(codAluno - 1, WorkNote(notaDoAluno, 'Test'));
              break;
            default:
              throw Exception('Opção inválida');
          }
        }
        optionsMenu();
        break;

      case 3:
        turma.listar();
        optionsMenu();
        break;

      case 4:
        break;

      case 5:
        print(turma.exportarJson());

      default:
        stdout.writeln('Opção inválida!');
    }
  }
}

void optionsMenu() {
  stdout.writeln('1 - Cadastrar alunos.');
  stdout.writeln('2 - Lançar notas.');
  stdout.writeln('3 - Listar médias.');
  stdout.writeln('4 - Sair');
  stdout.writeln('5 - Exportar para Json');
}
