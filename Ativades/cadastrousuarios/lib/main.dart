import 'package:flutter/material.dart';
import 'TelaConfirmacao.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cadastro de Usuário',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: const MyHomePage(title: 'Cadastro de Usuário'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final inputNome = TextEditingController();
  final inputIdade = TextEditingController();
  final inputEmail = TextEditingController();
  String? sexoSelecionado;
  bool aceitoTermos = false;
  final _formKey = GlobalKey<FormState>();

  void _mostrarErro(String mensagem) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(mensagem)));
  }

  void resetForm() {
    inputNome.clear();
    inputIdade.clear();
    inputEmail.clear();
    sexoSelecionado = null;
    aceitoTermos = false;
    setState(() {});
  }

  @override
  void dispose() {
    inputNome.dispose();
    inputIdade.dispose();
    inputEmail.dispose();
    super.dispose();
  }

  InputDecoration _inputStyle(String label, String hint) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text(
          widget.title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF1F08EE),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                const SizedBox(height: 20),
                const Text(
                  'Preencha os campos abaixo',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 30),
                SizedBox(
                  width: 300,
                  child: TextFormField(
                    controller: inputNome,
                    textInputAction: TextInputAction.next,
                    onFieldSubmitted: (_) => FocusScope.of(context).nextFocus(),
                    decoration: _inputStyle('Nome', 'Digite seu nome'),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'O nome não pode ser vazio';
                      }
                      return null;
                    },
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: 300,
                  child: TextFormField(
                    controller: inputIdade,
                    keyboardType: TextInputType.number,
                    textInputAction: TextInputAction.next,
                    onFieldSubmitted: (_) => FocusScope.of(context).nextFocus(),
                    decoration: _inputStyle('Idade', 'Digite sua idade'),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'A idade não pode ser vazia';
                      }
                      final idade = int.tryParse(value);
                      if (idade == null) {
                        return 'Digite um número válido';
                      }
                      if (idade < 18) {
                        return 'Deve ser maior ou igual a 18 anos';
                      }
                      return null;
                    },
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: 300,
                  child: TextFormField(
                    controller: inputEmail,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    onFieldSubmitted: (_) => FocusScope.of(context).nextFocus(),
                    decoration: _inputStyle('Email', 'Digite seu e-mail'),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'O e-mail não pode ser vazio';
                      }
                      if (!value.contains('@') || !value.contains('.')) {
                        return 'Digite um e-mail válido';
                      }
                      return null;
                    },
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: 300,
                  child: DropdownButtonFormField<String>(
                    value: sexoSelecionado,
                    hint: const Text('Selecione um sexo'),
                    decoration: InputDecoration(
                      labelText: 'Sexo',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    items: const [
                      DropdownMenuItem(
                        value: 'Masculino',
                        child: Text('Masculino'),
                      ),
                      DropdownMenuItem(
                        value: 'Feminino',
                        child: Text('Feminino'),
                      ),
                      DropdownMenuItem(value: 'Outro', child: Text('Outro')),
                    ],
                    onChanged: (value) {
                      setState(() {
                        sexoSelecionado = value;
                      });
                    },
                    validator: (value) {
                      if (value == null) {
                        return 'Selecione o sexo';
                      }
                      return null;
                    },
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: 300,
                  child: CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text(
                      'Aceito os termos de uso e privacidade',
                      style: TextStyle(fontSize: 16),
                    ),
                    value: aceitoTermos,
                    onChanged: (value) {
                      setState(() {
                        aceitoTermos = value!;
                      });
                    },
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: 300,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    onPressed: () async {
                      FocusScope.of(context).unfocus();
                      if (!_formKey.currentState!.validate()) return;
                      if (!aceitoTermos) {
                        _mostrarErro('Você deve aceitar os termos');
                        return;
                      }

                      final result = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => TelaConfirmacao(
                            nome: inputNome.text,
                            idade: inputIdade.text,
                            email: inputEmail.text,
                            sexo: sexoSelecionado!,
                            aceitoTermos: aceitoTermos,
                          ),
                        ),
                      );

                      if (result == true) {
                        resetForm();
                      }
                    },
                    child: const Text('Cadastrar'),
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
