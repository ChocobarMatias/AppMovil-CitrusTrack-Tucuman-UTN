import 'dart:async';
import 'package:web_socket_channel/web_socket_channel.dart';
import '../config/config.dart';

/// Servicio WebSocket para alertas y notificaciones en tiempo real
class WebSocketService {
  WebSocketChannel? _channel;
  StreamController<dynamic>? _messageController;
  bool _isConnected = false;

  /// Obtener stream de mensajes
  Stream<dynamic>? get messages => _messageController?.stream;

  /// Estado de conexión
  bool get isConnected => _isConnected;

  /// Conectar al servidor WebSocket
  Future<void> connect(String token) async {
    try {
      final uri = Uri.parse('${Config.wsUrl}?token=$token');
      _channel = WebSocketChannel.connect(uri);
      _messageController = StreamController<dynamic>.broadcast();

      _channel?.stream.listen(
        (message) {
          print('📨 Mensaje WebSocket recibido: $message');
          _messageController?.add(message);
        },
        onDone: () {
          print('✅ WebSocket desconectado');
          _isConnected = false;
        },
        onError: (error) {
          print('❌ Error WebSocket: $error');
          _isConnected = false;
        },
      );

      _isConnected = true;
      print('✅ WebSocket conectado');
    } catch (e) {
      print('❌ Error conectando WebSocket: $e');
      _isConnected = false;
    }
  }

  /// Enviar mensaje al servidor
  void send(dynamic message) {
    if (_isConnected && _channel != null) {
      _channel?.sink.add(message);
      print('📤 Mensaje enviado: $message');
    } else {
      print('❌ WebSocket no conectado, no se puede enviar mensaje');
    }
  }

  /// Cerrar conexión WebSocket
  void disconnect() {
    _channel?.sink.close();
    _messageController?.close();
    _isConnected = false;
    print('🔌 WebSocket desconectado manualmente');
  }

  /// Dispose (liberar recursos)
  void dispose() {
    disconnect();
  }
}
