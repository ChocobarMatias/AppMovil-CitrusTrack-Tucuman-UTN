/// Modelo de Caja de Naranjas
class Caja {
  final String id;
  final String codigoQR;
  final String estado; // 'recolectada', 'en_transito', 'entregada'
  final DateTime fechaRecoleccion;
  final String? recolectorId;
  final String? viajeId;
  final double? latitud;
  final double? longitud;

  Caja({
    required this.id,
    required this.codigoQR,
    required this.estado,
    required this.fechaRecoleccion,
    this.recolectorId,
    this.viajeId,
    this.latitud,
    this.longitud,
  });

  factory Caja.fromJson(Map<String, dynamic> json) {
    return Caja(
      id: json['id'] ?? json['_id'] ?? '',
      codigoQR: json['codigoQR'] ?? '',
      estado: json['estado'] ?? 'recolectada',
      fechaRecoleccion: json['fechaRecoleccion'] != null
          ? DateTime.parse(json['fechaRecoleccion'])
          : DateTime.now(),
      recolectorId: json['recolectorId'],
      viajeId: json['viajeId'],
      latitud: json['latitud']?.toDouble(),
      longitud: json['longitud']?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'codigoQR': codigoQR,
      'estado': estado,
      'fechaRecoleccion': fechaRecoleccion.toIso8601String(),
      'recolectorId': recolectorId,
      'viajeId': viajeId,
      'latitud': latitud,
      'longitud': longitud,
    };
  }
}
