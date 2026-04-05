import 'package:flutter/material.dart';
import 'tela2.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Cadastro',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const CadastroScreen(),
    );
  }
}

class CadastroScreen extends StatefulWidget {
  const CadastroScreen({super.key});

  @override
  State<CadastroScreen> createState() => _CadastroScreenState();
}

class _CadastroScreenState extends State<CadastroScreen> {
  final _nomeController = TextEditingController();
  final _idadeController = TextEditingController();
  final _emailController = TextEditingController();

  final _focusIdade = FocusNode();
  final _focusEmail = FocusNode();

  String? _sexo;
  bool _aceitou = false;

  void _mostrarErro(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg)),
    );
  }

  void _validar() {
    String nome = _nomeController.text.trim();
    String idadeStr = _idadeController.text.trim();
    String email = _emailController.text.trim();

    if (nome.isEmpty) return _mostrarErro('Nome é obrigatório');
    if (idadeStr.isEmpty) return _mostrarErro('Idade é obrigatória');

    int idade;
    try {
      idade = int.parse(idadeStr);
    } catch (_) {
      return _mostrarErro('Idade deve ser um número');
    }

    if (idade < 18) return _mostrarErro('Idade deve ser >= 18');

    if (email.isEmpty || !email.contains('@') || !email.contains('.')) {
      return _mostrarErro('Email inválido');
    }

    if (_sexo == null) return _mostrarErro('Selecione o sexo');
    if (!_aceitou) return _mostrarErro('Aceite os termos');

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => Tela2(
          nome: nome,
          idade: idade,
          email: email,
          sexo: _sexo!,
          aceitou: _aceitou,
        ),
      ),
    );
  }

  InputDecoration _input(String hint) {
    return InputDecoration(
      hintText: hint,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cadastro de Usuário')),
      backgroundColor: Colors.grey[100],
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Preencha os campos abaixo',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),

                // Nome
                TextField(
                  controller: _nomeController,
                  textInputAction: TextInputAction.next,
                  onSubmitted: (_) =>
                      FocusScope.of(context).requestFocus(_focusIdade),
                  decoration: _input('Nome'),
                ),
                const SizedBox(height: 12),

                // Idade
                TextField(
                  controller: _idadeController,
                  focusNode: _focusIdade,
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.next,
                  onSubmitted: (_) =>
                      FocusScope.of(context).requestFocus(_focusEmail),
                  decoration: _input('Idade'),
                ),
                const SizedBox(height: 12),

                // Email
                TextField(
                  controller: _emailController,
                  focusNode: _focusEmail,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.done,
                  decoration: _input('Email'),
                ),
                const SizedBox(height: 12),

                // Sexo
                DropdownButtonFormField<String>(
                  value: _sexo,
                  decoration: _input('Sexo'),
                  items: ['Masculino', 'Feminino', 'Outro']
                      .map((e) =>
                      DropdownMenuItem(value: e, child: Text(e)))
                      .toList(),
                  onChanged: (v) => setState(() => _sexo = v),
                ),
                const SizedBox(height: 12),

                // Checkbox
                Row(
                  children: [
                    Checkbox(
                      value: _aceitou,
                      onChanged: (v) =>
                          setState(() => _aceitou = v!),
                    ),
                    const Expanded(
                      child: Text('Aceito os termos de uso'),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // Botão
                ElevatedButton(
                  onPressed: _validar,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: const Text(
                    'Cadastrar',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}