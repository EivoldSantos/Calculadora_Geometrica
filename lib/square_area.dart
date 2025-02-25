import 'package:flutter/material.dart';

class SquareArea extends StatelessWidget {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Área do Quadrado'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: <Widget>[
            TextField(
              controller: _controller,
              decoration: InputDecoration(labelText: 'Lado do quadrado'),
              keyboardType: TextInputType.number,
            ),
            ElevatedButton(
              onPressed: () {
                double lado = double.parse(_controller.text);
                double area = lado * lado;
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: Text('Resultado'),
                    content: Text('Área do quadrado: $area'),
                    actions: <Widget>[
                      TextButton(
                        child: Text('OK'),
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                      ),
                    ],
                  ),
                );
              },
              child: Text('Calcular Área'),
            ),
          ],
        ),
      ),
    );
  }
}