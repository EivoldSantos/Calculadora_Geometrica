import 'package:flutter/material.dart';

class NumberInfo extends StatelessWidget {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Número Anterior e Posterior'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: <Widget>[
            TextField(
              controller: _controller,
              decoration: InputDecoration(labelText: 'Digite um número'),
              keyboardType: TextInputType.number,
            ),
            ElevatedButton(
              onPressed: () {
                int number = int.parse(_controller.text);
                int previous = number - 1;
                int next = number + 1;
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: Text('Resultado'),
                    content: Text('Número anterior: $previous\nNúmero posterior: $next'),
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
              child: Text('Calcular'),
            ),
          ],
        ),
      ),
    );
  }
}