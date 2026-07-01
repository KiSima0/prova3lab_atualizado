class Anotacao {
  int? id;
  String titulo;
  String conteudo;
  int disciplinaId;

  Anotacao({
    this.id,
    required this.titulo,
    required this.conteudo,
    required this.disciplinaId,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'titulo': titulo,
      'conteudo': conteudo,
      'disciplinaId': disciplinaId,
    };
  }

  factory Anotacao.fromMap(Map<String, dynamic> map) {
    return Anotacao(
      id: map['id'],
      titulo: map['titulo'],
      conteudo: map['conteudo'],
      disciplinaId: map['disciplinaId'],
    );
  }
}