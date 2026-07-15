import 'note.dart';

class TestNote extends Note {
  @override
  double get peso => 2;
  @override
  String get tipo => 'Test';

  TestNote(super.valor, super.descricao);
}
