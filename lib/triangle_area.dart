import 'package:flutter/material.dart';

class TriangleArea extends StatelessWidget {
  final TextEditingController baseController = TextEditingController();
  final TextEditingController heightController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Área do Triângulo'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: <Widget>[
            TextField(
              controller: baseController,
              decoration: InputDecoration(labelText: 'Base do Triângulo'),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: heightController,
              decoration: InputDecoration(labelText: 'Altura do Triângulo'),
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                double base = double.parse(baseController.text);
                double height = double.parse(heightController.text);
                double area = 0.5 * base * height;
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: Text('Resultado'),
                    content: Text('Área do Triângulo: $area'),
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