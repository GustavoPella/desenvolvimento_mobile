import 'package:flutter/material.dart';

class TelaResultado extends StatelessWidget {
  final String escolhaApp;
  final String suaEscolha;
  final String resultado;

  const TelaResultado({
    super.key,
    required this.escolhaApp,
    required this.suaEscolha,
    required this.resultado,
  });

  String getImagemResultado() {
    if (resultado == "vitória") {
      return "assets/icons8-vitória-48.png";
    } else if (resultado == "derrota") {
      return "assets/icons8-perder-48.png";
    } else {
      return "assets/icons8-aperto-de-mãos-100.png";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      appBar: AppBar(
        backgroundColor: Colors.red,
        title: const Text("Pedra,Papel, Tesoura"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            /// Escolha do APP
            Image.asset(
              escolhaApp,
              width: 120,
            ),

            const SizedBox(height: 10),

            const Text(
              "Escolha do APP",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 40),

            /// Sua escolha
            Image.asset(
              suaEscolha,
              width: 120,
            ),

            const SizedBox(height: 10),

            const Text(
              "Sua Escolha",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 40),

            /// Resultado
            Image.asset(
              getImagemResultado(),
              width: 80,
            ),

            const SizedBox(height: 10),

            Text(
              resultado,
              style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold
              ),
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 15),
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
      ),
    );
  }
}
