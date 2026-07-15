import 'note.dart';

class WorkNote extends Note {
  WorkNote(super.valor, super.descricao);

  @override
  double get peso => 1;
  @override
  String get tipo => 'Work';
}
