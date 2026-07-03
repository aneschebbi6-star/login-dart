class AuthService {
  static const _correctUser = 'anes';
  static const _correctPass = 'Anes1239';

  /// Simulate authentication (could call an API or local storage)
  Future<bool> authenticate(String username, String password) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return username.trim() == _correctUser && password == _correctPass;
  }
}
