import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Calculadora Geométrica'),
        centerTitle: true,
        elevation: 4.0, // Sombra do AppBar
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [const Color.fromARGB(255, 255, 0, 0), const Color.fromARGB(255, 0, 102, 192)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: ListView(
            padding: EdgeInsets.all(20),
            shrinkWrap: true, // Ajusta ao conteúdo
            children: <Widget>[
              SizedBox(height: 50),
              Text(
                'Escolha uma opção:',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: const Color.fromARGB(255, 0, 0, 0),
                    ),
              ),
              SizedBox(height: 40),
              _buildButton(context, 'Área do Quadrado', '/square'),
              _buildButton(context, 'Área do Retângulo', '/rectangle'),
              _buildButton(context, 'Área do Triângulo', '/triangle'),
              _buildButton(context, 'Informações do Número', '/number'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildButton(BuildContext context, String title, String route) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: ElevatedButton(
        onPressed: () {
          Navigator.pushNamed(context, route);
        },
        child: Text(
          title,
          style: TextStyle(fontSize: 20, color: const Color.fromARGB(255, 0, 0, 0)),
          semanticsLabel: 'Botão para calcular $title',
        ),
      ),
    );
  }
}