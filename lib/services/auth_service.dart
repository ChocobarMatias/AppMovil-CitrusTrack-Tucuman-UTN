import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import '../models/usuario.dart';
import '../config/config.dart';
import 'api_service.dart';

/// Servicio de autenticación (login, registro, logout)
class AuthService {
  final ApiService _apiService = ApiService();
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  static const String _tokenKey = 'jwt_token';
  static const String _userKey = 'user_data';

  /// Login de usuario
  Future<Usuario?> login(String email, String password) async {
    try {
      final response = await _apiService.post(
        Config.loginEndpoint,
        data: {
          'email': email,
          'password': password,
        },
      );

      if (response.statusCode == 200) {
        final token = response.data['token'];
        final userData = response.data['usuario'];

        // Guardar token y datos de usuario
        await _storage.write(key: _tokenKey, value: token);
        await _storage.write(key: _userKey, value: userData.toString());

        // Configurar token en API Service
        _apiService.setToken(token);

        return Usuario.fromJson(userData);
      }
      return null;
    } catch (e) {
      print('❌ Error en login: $e');
      return null;
    }
  }

  /// Registro de usuario
  Future<Usuario?> registro({
    required String nombre,
    required String email,
    required String password,
    required String rol,
  }) async {
    try {
      final response = await _apiService.post(
        Config.registroEndpoint,
        data: {
          'nombre': nombre,
          'email': email,
          'password': password,
          'rol': rol,
        },
      );

      if (response.statusCode == 201 || response.statusCode == 200) {
        return Usuario.fromJson(response.data['usuario']);
      }
      return null;
    } catch (e) {
      print('❌ Error en registro: $e');
      return null;
    }
  }

  /// Cerrar sesión
  Future<void> logout() async {
    await _storage.delete(key: _tokenKey);
    await _storage.delete(key: _userKey);
    _apiService.clearToken();
  }

  /// Verificar si el token es válido
  Future<bool> isTokenValid() async {
    final token = await _storage.read(key: _tokenKey);
    if (token == null) return false;

    try {
      return !JwtDecoder.isExpired(token);
    } catch (e) {
      return false;
    }
  }

  /// Obtener token almacenado
  Future<String?> getToken() async {
    return await _storage.read(key: _tokenKey);
  }

  /// Obtener usuario actual
  Future<Usuario?> getCurrentUser() async {
    final token = await getToken();
    if (token == null) return null;

    try {
      final decodedToken = JwtDecoder.decode(token);
      return Usuario.fromJson(decodedToken);
    } catch (e) {
      return null;
    }
  }
}
