import 'package:flutter/material.dart';

class RadioPage extends StatelessWidget {
  const RadioPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Rádio Online')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: const [
            Text('Pedir Música', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 12),
            _MusicRequestForm(),
          ],
        ),
      ),
    );
  }
}

class _MusicRequestForm extends StatefulWidget {
  const _MusicRequestForm();

  @override
  State<_MusicRequestForm> createState() => _MusicRequestFormState();
}

class _MusicRequestFormState extends State<_MusicRequestForm> {
  final _formKey = GlobalKey<FormState>();
  final _nome = TextEditingController();
  final _cidade = TextEditingController();
  final _musica = TextEditingController();
  final _mensagem = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          TextFormField(controller: _nome, decoration: const InputDecoration(labelText: 'Nome')),
          TextFormField(controller: _cidade, decoration: const InputDecoration(labelText: 'Cidade')),
          TextFormField(controller: _musica, decoration: const InputDecoration(labelText: 'Música')),
          TextFormField(controller: _mensagem, decoration: const InputDecoration(labelText: 'Mensagem')),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Pedido enviado para a rádio!')),
              );
            },
            child: const Text('Enviar pedido'),
          ),
        ],
      ),
    );
  }
}
