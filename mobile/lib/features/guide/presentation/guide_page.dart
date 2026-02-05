import 'package:flutter/material.dart';

class GuidePage extends StatelessWidget {
  const GuidePage({super.key});

  static const categories = ['Mercado', 'Restaurante', 'Oficina', 'Loja', 'Serviços'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Guia Comercial')),
      body: ListView.builder(
        itemCount: categories.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: const Icon(Icons.category),
            title: Text(categories[index]),
            subtitle: const Text('Listagem de lojistas com prioridade por plano'),
            trailing: const Icon(Icons.chevron_right),
          );
        },
      ),
    );
  }
}
