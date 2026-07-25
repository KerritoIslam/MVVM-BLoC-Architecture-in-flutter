import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/login_bloc.dart';
import 'views/login_view.dart';

void main() {
  runApp(const BlocLoginApp());
}

class BlocLoginApp extends StatelessWidget {
  const BlocLoginApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => LoginBloc(),
      child: MaterialApp(
        title: 'BLoC Login',
        theme: ThemeData(colorSchemeSeed: Colors.orange, useMaterial3: true),
        home: const LoginView(),
      ),
    );
  }
}
