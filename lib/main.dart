import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:jokenpo/pages/tela1.dart';
import 'package:jokenpo/pages/tela2.dart';
import 'package:jokenpo/pages/tela3.dart';

final router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (context, state) => const Tela1()),
    GoRoute(path: '/jogo', builder: (context, state) => const Tela2()),
    GoRoute(
      path: '/resultado',
      builder: (context, state) {
        final escolha = state.extra as String;
        return Tela3(escolhaJogador: escolha);
      },
    ),
  ],
);

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: router,
    );
  }
}
