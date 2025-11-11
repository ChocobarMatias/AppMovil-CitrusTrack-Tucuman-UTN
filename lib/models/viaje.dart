/// Modelo de Viaje
class Viaje {
  final String id;
  final String conductorId;
  final String estado; // 'iniciado', 'en_curso', 'finalizado'
  final DateTime fechaInicio;
  final DateTime? fechaFin;
  final List<String> cajasIds;
  final double? latitudOrigen;
  final double? longitudOrigen;
  final double? latitudDestino;
  final double? longitudDestino;

  Viaje({
    required this.id,
    required this.conductorId,
    required this.estado,
    required this.fechaInicio,
    this.fechaFin,
    required this.cajasIds,
    this.latitudOrigen,
    this.longitudOrigen,
    this.latitudDestino,
    this.longitudDestino,
  });

  factory Viaje.fromJson(Map<String, dynamic> json) {
    return Viaje(
      id: json['id'] ?? json['_id'] ?? '',
      conductorId: json['conductorId'] ?? '',
      estado: json['estado'] ?? 'iniciado',
      fechaInicio: json['fechaInicio'] != null
          ? DateTime.parse(json['fechaInicio'])
          : DateTime.now(),
      fechaFin: json['fechaFin'] != null
          ? DateTime.parse(json['fechaFin'])
          : null,
      cajasIds: List<String>.from(json['cajasIds'] ?? []),
      latitudOrigen: json['latitudOrigen']?.toDouble(),
      longitudOrigen: json['longitudOrigen']?.toDouble(),
      latitudDestino: json['latitudDestino']?.toDouble(),
      longitudDestino: json['longitudDestino']?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'conductorId': conductorId,
      'estado': estado,
      'fechaInicio': fechaInicio.toIso8601String(),
      'fechaFin': fechaFin?.toIso8601String(),
      'cajasIds': cajasIds,
      'latitudOrigen': latitudOrigen,
      'longitudOrigen': longitudOrigen,
      'latitudDestino': latitudDestino,
      'longitudDestino': longitudDestino,
    };
  }
}
