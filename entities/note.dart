import 'test_note.dart';
import 'work_note.dart';

abstract class Note {
  double valor;
  String descricao;
  double get peso;
  String get tipo;

  Note(this.valor, this.descricao);

  Map<String, dynamic> toMap() =>
    {'valor': valor, 'descricao': descricao, 'tipo': tipo, 'peso': peso};
    
  static Note fromMap(Map<String, dynamic> map) {
    switch (map['tipo']) {
      case 'Test':
        return TestNote(map['valor'], map['descricao']);
      case 'Work':
        return WorkNote(map['valor'], map['descricao']);
      default:
        throw Exception('Tipo de nota desconhecido: ${map['tipo']}');
    }
  }
}