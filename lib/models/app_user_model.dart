class AppUserModel {
  final String uid;
  final String nombres;
  final String apellidos;
  final String dni;
  final String correo;
  final String telefono;
  final String rol;
  final DateTime fechaRegistro;

  AppUserModel({
    required this.uid,
    required this.nombres,
    required this.apellidos,
    required this.dni,
    required this.correo,
    required this.telefono,
    required this.rol,
    required this.fechaRegistro,
  });

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'nombres': nombres,
      'apellidos': apellidos,
      'dni': dni,
      'correo': correo,
      'telefono': telefono,
      'rol': rol,
      'fechaRegistro': fechaRegistro.toIso8601String(),
    };
  }

  factory AppUserModel.fromMap(Map<String, dynamic> map) {
    return AppUserModel(
      uid: map['uid'] ?? '',
      nombres: map['nombres'] ?? '',
      apellidos: map['apellidos'] ?? '',
      dni: map['dni'] ?? '',
      correo: map['correo'] ?? '',
      telefono: map['telefono'] ?? '',
      rol: map['rol'] ?? 'paciente',
      fechaRegistro:
          DateTime.tryParse(map['fechaRegistro'] ?? '') ?? DateTime.now(),
    );
  }
}
