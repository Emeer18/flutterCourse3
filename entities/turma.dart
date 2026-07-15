import 'dart:io';
import 'dart:convert';
import 'note.dart';
import 'students.dart';

class Turma {
  final List<Students> _students = [];

  cadastrarAluno(String name) {
    _students.add(Students(name));
  }

  lancarNota(int i, Note n) {
    _students[i].notes.add(n);
  }

  int get totalStudents => _students.length;

  listar() {
    for (var aluno in _students) {
      print('Aluno: ${aluno.name}');
      for (var n in aluno.notes) {
        print('${n.tipo}: ${n.valor} (peso ${n.peso})');
      }
      stdout.writeln('Média: ${aluno.media}');
      stdout.writeln('');
    }
  }

  listarAlunos() {
    for (int i = 0; i < _students.length; i++) {
      stdout.writeln('${i + 1} - ${_students[i].name}');
    }
  }

  String exportarJson() {
    return jsonEncode(_students.map((a) => a.toMap()).toList());
  }
}
