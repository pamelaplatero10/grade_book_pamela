class Student {
  final int? id;
  final String nombre;
  final double nota;

  Student({
    this.id,
    required this.nombre,
    required this.nota,
  });

  factory Student.fromJson(Map<String, dynamic> json) {
    return Student(
      id: json['id'] as int?,
      nombre: json['nombre'] as String,
      nota: (json['nota'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'nombre': nombre,
      'nota': nota,
    };
  }

  // 💗 formato bonito
  String get notaFormateada => nota.toStringAsFixed(1);

  // 💗 estados claros para UI
  String get estadoNota {
    if (nota >= 9.0) return 'Excelente 💗';
    if (nota >= 7.0) return 'Bueno';
    if (nota >= 6.0) return 'Aprobado';
    return 'Reprobado';
  }
}
