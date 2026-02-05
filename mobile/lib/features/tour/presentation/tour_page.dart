import 'package:flutter/material.dart';

class TourPage extends StatelessWidget {
  const TourPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tour da Cidade')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          Card(
            child: ListTile(
              leading: Icon(Icons.place),
              title: Text('Ponto turístico exemplo'),
              subtitle: Text('Descrição + link maps + imagem via storage'),
            ),
          ),
        ],
      ),
    );
  }
}
