/// Configuración global de la aplicación CitrusTrack Mobile
class Config {
  // URL base del backend Node.js
  // Para emulador Android: usar 10.0.2.2
  // Para dispositivo físico: usar IP de tu red local (ej: 192.168.1.100)
  static const String baseUrl = 'http://10.0.2.2:8000';
  
  // Endpoints API
  static const String loginEndpoint = '/api/auth/login';
  static const String registroEndpoint = '/api/auth/registro';
  static const String cajaEndpoint = '/api/cajas';
  static const String viajeEndpoint = '/api/viajes';
  
  // WebSocket URL
  static const String wsUrl = 'ws://10.0.2.2:8000';
  
  // Configuración GPS
  static const double distanciaMaximaMetros = 100.0; // 100 metros
  
  // Timeout de peticiones HTTP
  static const Duration timeout = Duration(seconds: 30);
}
