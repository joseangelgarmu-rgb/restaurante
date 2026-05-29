class Comida {
  final int? id;
  final String nombre;
  final String categoria;
  final String descripcion;
  final int calificacion;
  final String? foto;

  const Comida({
    this.id,
    required this.nombre,
    required this.categoria,
    required this.descripcion,
    required this.calificacion,
    this.foto,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nombre': nombre,
      'categoria': categoria,
      'descripcion': descripcion,
      'calificacion': calificacion,
      'foto': foto,
    };
  }

  factory Comida.fromMap(Map<String, dynamic> map) {
    return Comida(
      id: map['id'],
      nombre: map['nombre'],
      categoria: map['categoria'],
      descripcion: map['descripcion'],
      calificacion: map['calificacion'],
      foto: map['foto'],
    );
  }
}