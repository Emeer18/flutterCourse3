import 'note.dart';

class Students {
  String name;
  List<Note> notes = [];

  Students(this.name);

  double get media {
    if (notes.isEmpty) return 0;
    double sum = 0, somaPesos = 0;
    for (var n in notes) {
      sum += n.valor * n.peso;
      somaPesos += n.peso;
    }
    return sum / somaPesos;
  }

  Map<String, dynamic> toMap() {
  return {
    'name': name,
    'notes': notes.map((n) => n.toMap()).toList(),
  };
}
}
