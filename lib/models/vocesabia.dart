class VoceSabia {
  String id;
  String titulo;
  String descricao;
  DateTime timestamp;

  VoceSabia({
    required this.id,
    required this.titulo,
    required this.descricao,
    required this.timestamp,
  });

  Map<String, dynamic> toMap() {
    return {
      'titulo': titulo,
      'descricao': descricao,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  // Cria objeto a partir de Map do Firestore
  factory VoceSabia.fromMap(Map<String, dynamic> map, String id) {
    return VoceSabia(
      id: id,
      titulo: map['titulo'] as String,
      descricao: map['descricao'] as String,
      timestamp: DateTime.parse(map['timestamp'] as String),
    );
  }
}
