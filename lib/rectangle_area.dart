import 'package:flutter/material.dart';

class RectangleArea extends StatelessWidget {
  final TextEditingController _lengthController = TextEditingController();
  final TextEditingController _widthController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Área do Retângulo'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: <Widget>[
            TextField(
              controller: _lengthController,
              decoration: InputDecoration(labelText: 'Comprimento'),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: _widthController,
              decoration: InputDecoration(labelText: 'Largura'),
              keyboardType: TextInputType.number,
            ),
            ElevatedButton(
              onPressed: () {
                double length = double.parse(_lengthController.text);
                double width = double.parse(_widthController.text);
                double area = length * width;
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: Text('Resultado'),
                    content: Text('Área do retângulo: $area'),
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