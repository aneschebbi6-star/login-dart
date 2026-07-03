import 'package:flutter/material.dart';
import 'services/auth_service.dart';
import 'viewmodels/login_viewmodel.dart';
import 'views/login_view.dart';
import 'views/home_view.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = AuthService();
    return MaterialApp(
      title: 'Login Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: '/',
      routes: {
        '/': (context) => LoginView(viewModel: LoginViewModel(auth)),
        '/home': (context) => const HomeView(),
      },
    );
  }
}
