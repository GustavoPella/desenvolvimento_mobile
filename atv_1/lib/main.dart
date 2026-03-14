import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Home(),
    );
  }
}

class Home extends StatelessWidget {
  const Home({super.key});

  void jogar(BuildContext context, String escolhaUsuario) {

    List opcoes = [
      "assets/pedra.png",
      "assets/papel.png",
      "assets/tesoura.png"
    ];

    final random = Random();
    String escolhaApp = opcoes[random.nextInt(3)];

    String resultado = "";

    if (escolhaUsuario == escolhaApp) {
      resultado = "empate";
    } else if (
    (escolhaUsuario.contains("pedra") && escolhaApp.contains("tesoura")) ||
        (escolhaUsuario.contains("tesoura") && escolhaApp.contains("papel")) ||
        (escolhaUsuario.contains("papel") && escolhaApp.contains("pedra"))) {
      resultado = "vitória";
    } else {
      resultado = "derrota";
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => TelaResultado(
          escolhaApp: escolhaApp,
          escolhaUsuario: escolhaUsuario,
          resultado: resultado,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pedra,Papel,Tesoura"),
        backgroundColor: Colors.red,
        centerTitle: true,
      ),

      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [

          Column(
            children: [

              Image.asset(
                "assets/padrao.png",
                width: 120,
              ),

              const SizedBox(height: 10),

              const Text(
                "Escolha do APP",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              )
            ],
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [

              GestureDetector(
                onTap: () => jogar(context, "assets/pedra.png"),
                child: Image.asset(
                  "assets/pedra.png",
                  width: 80,
                ),
              ),

              GestureDetector(
                onTap: () => jogar(context, "assets/papel.png"),
                child: Image.asset(
                  "assets/papel.png",
                  width: 80,
                ),
              ),

              GestureDetector(
                onTap: () => jogar(context, "assets/tesoura.png"),
                child: Image.asset(
                  "assets/tesoura.png",
                  width: 80,
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}

class TelaResultado extends StatelessWidget {

  final String escolhaApp;
  final String escolhaUsuario;
  final String resultado;

  const TelaResultado({
    super.key,
    required this.escolhaApp,
    required this.escolhaUsuario,
    required this.resultado,
  });

  String getImagemResultado() {

    if (resultado == "vitória") {
      return "assets/icons8-vitória-48.png";
    }

    if (resultado == "derrota") {
      return "assets/icons8-perder-48.png";
    }

    return "assets/icons8-aperto-de-mãos-100.png";
  }

  String getTextoResultado() {

    if (resultado == "vitória") {
      return "Você venceu!";
    }

    if (resultado == "derrota") {
      return "Você perdeu!";
    }

    return "Empate!";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: Colors.grey[300],

      appBar: AppBar(
        title: const Text("Resultado"),
        backgroundColor: Colors.red,
        centerTitle: true,
      ),

      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [

          Column(
            children: [

              Image.asset(
                escolhaApp,
                width: 120,
              ),

              const SizedBox(height: 10),

              const Text(
                "Escolha do APP",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          Column(
            children: [

              Image.asset(
                escolhaUsuario,
                width: 120,
              ),

              const SizedBox(height: 10),

              const Text(
                "Sua Escolha",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          Column(
            children: [

              Image.asset(
                getImagemResultado(),
                width: 80,
              ),

              const SizedBox(height: 10),

              Text(
                getTextoResultado(),
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              padding: const EdgeInsets.symmetric(
                horizontal: 40,
                vertical: 15,
              ),
            ),
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text(
              "Jogar novamente",
              style: TextStyle(fontSize: 18),
            ),
          )
        ],
      ),
    );
  }
}
