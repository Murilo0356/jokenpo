import 'dart:math';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Tela3 extends StatelessWidget {
  final String escolhaJogador;

  const Tela3({super.key, required this.escolhaJogador});

  String getImagem(String escolha) {
    switch (escolha) {
      case "Pedra":
        return "imagens/pedra.png";
      case "Papel":
        return "imagens/papel.png";
      default:
        return "imagens/tesoura.png";
    }
  }

  @override
  Widget build(BuildContext context) {
    List<String> jogadas = ["Pedra", "Papel", "Tesoura"];

    String escolhaComputador = jogadas[Random().nextInt(3)];

    String resultado;

    if (escolhaJogador == escolhaComputador) {
      resultado = "EMPATE!";
    } else if ((escolhaJogador == "Pedra" && escolhaComputador == "Tesoura") ||
        (escolhaJogador == "Papel" && escolhaComputador == "Pedra") ||
        (escolhaJogador == "Tesoura" && escolhaComputador == "Papel")) {
      resultado = "VOCÊ VENCEU!";
    } else {
      resultado = "VOCÊ PERDEU!";
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 51, 219, 163),
        title: const Text("Resultado"),
        centerTitle: true,
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Você escolheu", style: TextStyle(fontSize: 22)),

            Image.asset(getImagem(escolhaJogador), width: 180),

            Text(escolhaJogador, style: const TextStyle(fontSize: 24)),

            const SizedBox(height: 40),

            const Text("Computador escolheu", style: TextStyle(fontSize: 22)),

            Image.asset(getImagem(escolhaComputador), width: 180),

            Text(escolhaComputador, style: const TextStyle(fontSize: 24)),

            const SizedBox(height: 50),

            Text(
              resultado,
              style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 40),

            ElevatedButton(
              onPressed: () {
                context.go('/jogo');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigo,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 35,
                  vertical: 18,
                ),
                elevation: 8,
                shadowColor: Colors.black45,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                  side: const BorderSide(color: Colors.white, width: 2),
                ),
                textStyle: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              child: const Text("Jogar novamente"),
            ),
          ],
        ),
      ),
    );
  }
}
