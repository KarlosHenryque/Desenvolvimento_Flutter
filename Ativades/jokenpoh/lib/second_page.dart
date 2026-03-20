import 'package:flutter/material.dart';
import 'dart:math';

class SecondPage extends StatelessWidget {
  final String escolha;

  const SecondPage({super.key, required this.escolha});

  String _escolhaApp() {
    final opcoes = ['pedra', 'papel', 'tesoura'];
    return opcoes[Random().nextInt(3)];
  }

  String _resultado(String usuario, String app) {
    if (usuario == app) return 'empate';
    if (usuario == 'pedra' && app == 'tesoura') return 'venceu';
    if (usuario == 'papel' && app == 'pedra') return 'venceu';
    if (usuario == 'tesoura' && app == 'papel') return 'venceu';
    return 'perdeu';
  }

  String _imagemResultado(String resultado) {
    if (resultado == 'venceu') return 'assets/icons8-vitória-48.png';
    if (resultado == 'perdeu') return 'assets/icons8-perder-48.png';
    return 'assets/icons8-aperto-de-mãos-100.png';
  }

  String _imagemEscolha(String escolha) {
    return 'assets/$escolha.png';
  }

  @override
  Widget build(BuildContext context) {
    final app = _escolhaApp();
    final resultado = _resultado(escolha, app);

    return Scaffold(
      appBar: AppBar(
        title: Text('Pedra, Papel e Tesoura'),
        automaticallyImplyLeading: false,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Column(
              children: [
                Image.asset(_imagemEscolha(app), width: 140, height: 140),
                SizedBox(height: 8),
                Text(
                  'Escolha do APP',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 24),
                ),
              ],
            ),
            Column(
              children: [
                Image.asset(_imagemEscolha(escolha), width: 140, height: 140),
                SizedBox(height: 8),
                Text(
                  'Sua Escolha',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 24),
                ),
              ],
            ),
            Column(
              children: [
                Image.asset(
                  _imagemResultado(resultado),
                  width: 170,
                  height: 170,
                  fit: BoxFit.contain,
                ),
                SizedBox(height: 8),
                Text(
                  resultado == 'venceu'
                      ? 'Você Venceu !'
                      : resultado == 'perdeu'
                      ? 'Você Perdeu !'
                      : 'Empate',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 24),
                ),
              ],
            ),
            SizedBox(
              width: 300,
              height: 47,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFFEFF1F1F),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    'Jogar Novamente',
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 24),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
