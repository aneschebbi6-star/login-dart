import 'package:flutter/material.dart';
import '../viewmodels/login_viewmodel.dart';

class LoginView extends StatefulWidget {
  final LoginViewModel viewModel;
  const LoginView({super.key, required this.viewModel});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _userCtrl = TextEditingController();
  final _passCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _userCtrl.addListener(() => widget.viewModel.username = _userCtrl.text);
    _passCtrl.addListener(() => widget.viewModel.password = _passCtrl.text);
    widget.viewModel.addListener(_vmListener);
  }

  void _vmListener() {
    if (widget.viewModel.errorMessage != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(widget.viewModel.errorMessage!)),
      );
    }
    setState(() {});
  }

  @override
  void dispose() {
    _userCtrl.dispose();
    _passCtrl.dispose();
    widget.viewModel.removeListener(_vmListener);
    super.dispose();
  }

  Future<void> _onLoginPressed() async {
    final ok = await widget.viewModel.login();
    if (ok) Navigator.of(context).pushReplacementNamed('/home');
  }

  @override
  Widget build(BuildContext context) {
    final vm = widget.viewModel;
    return Scaffold(
      appBar: AppBar(title: const Text('Connexion')),
      body: Center(
        child: SizedBox(
          width: 400,
          child: Card(
            margin: const EdgeInsets.all(16),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: _userCtrl,
                    decoration:
                        const InputDecoration(labelText: 'Nom d\'utilisateur'),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _passCtrl,
                    decoration:
                        const InputDecoration(labelText: 'Mot de passe'),
                    obscureText: true,
                    onSubmitted: (_) => _onLoginPressed(),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      vm.busy
                          ? const CircularProgressIndicator()
                          : ElevatedButton(
                              onPressed: _onLoginPressed,
                              child: const Text('Se connecter')),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
