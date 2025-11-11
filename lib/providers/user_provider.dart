import 'package:flutter/material.dart';
import '../models/usuario.dart';
import '../services/auth_service.dart';

/// Provider para gestionar el estado del usuario
class UserProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();
  Usuario? _usuario;
  bool _isLoading = false;

  Usuario? get usuario => _usuario;
  bool get isLoading => _isLoading;
  bool get isLoggedIn => _usuario != null;

  /// Inicializar usuario desde storage
  Future<void> init() async {
    _isLoading = true;
    notifyListeners();

    _usuario = await _authService.getCurrentUser();

    _isLoading = false;
    notifyListeners();
  }

  /// Login
  Future<bool> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();

    _usuario = await _authService.login(email, password);

    _isLoading = false;
    notifyListeners();

    return _usuario != null;
  }

  /// Logout
  Future<void> logout() async {
    await _authService.logout();
    _usuario = null;
    notifyListeners();
  }

  /// Actualizar datos del usuario
  void updateUser(Usuario nuevoUsuario) {
    _usuario = nuevoUsuario;
    notifyListeners();
  }
}
