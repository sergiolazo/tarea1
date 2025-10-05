class Nota {
  final int? id;
  final String titulo;
  final String contenido;
  final DateTime fechaActualizacion;
  final bool sincronizada;

  Nota({
    this.id,
    required this.titulo,
    required this.contenido,
    required this.fechaActualizacion,
    this.sincronizada = true,
  });

  factory Nota.fromMap(Map<String, dynamic> map) => Nota(
    id: map['id'],
    titulo: map['titulo'],
    contenido: map['contenido'],
    fechaActualizacion: DateTime.parse(map['fechaActualizacion']),
    sincronizada: map['sincronizada'] == 1,
  );

  Map<String, dynamic> toMap() => {
    'id': id,
    'titulo': titulo,
    'contenido': contenido,
    'fechaActualizacion': fechaActualizacion.toIso8601String(),
    'sincronizada': sincronizada ? 1 : 0,
  };

  Nota copiarCon({
    int? id,
    String? titulo,
    String? contenido,
    DateTime? fechaActualizacion,
    bool? sincronizada,
  }) {
    return Nota(
      id: id ?? this.id,
      titulo: titulo ?? this.titulo,
      contenido: contenido ?? this.contenido,
      fechaActualizacion: fechaActualizacion ?? this.fechaActualizacion,
      sincronizada: sincronizada ?? this.sincronizada,
    );
  }
}