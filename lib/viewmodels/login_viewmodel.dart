import 'package:flutter/foundation.dart';
import '../services/auth_service.dart';

class LoginViewModel extends ChangeNotifier {
  final AuthService _authService;

  String username = '';
  String password = '';
  bool busy = false;
  String? errorMessage;

  LoginViewModel(this._authService);

  Future<bool> login() async {
    busy = true;
    errorMessage = null;
    notifyListeners();

    final ok = await _authService.authenticate(username, password);

    busy = false;
    if (!ok) errorMessage = 'Nom d\'utilisateur ou mot de passe incorrect';
    notifyListeners();
    return ok;
  }
}
