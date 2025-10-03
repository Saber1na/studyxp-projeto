import 'package:flutter/material.dart';

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final _descricaoController = TextEditingController();
  final _xpController = TextEditingController();
  String _dificuldadeSelecionada = 'Médio'; // Valor inicial

  final Map<String, int> _mapaDeDificuldade = {
    'Trivial': 10,
    'Fácil': 25,
    'Médio': 50,
    'Difícil': 100,
    'Épico': 200,
  };

  @override
  void dispose() {
    _descricaoController.dispose();
    _xpController.dispose();
    super.dispose();
  }

  void _salvarTarefa() {
    final descricao = _descricaoController.text;
    // O XP agora vem do mapa de dificuldade
    final xp = _mapaDeDificuldade[_dificuldadeSelecionada]!;

    if (descricao.isNotEmpty) {
      Navigator.pop(context, {'descricao': descricao, 'xp': xp});
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Por favor, preencha a descrição da tarefa.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // Definimos _xpController com o valor inicial
    _xpController.text = _mapaDeDificuldade[_dificuldadeSelecionada].toString();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Adicionar Nova Missão'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _descricaoController,
              decoration: const InputDecoration(
                labelText: 'Descrição da Missão',
                border: OutlineInputBorder(),
              ),
              autofocus: true,
            ),
            const SizedBox(height: 24),
            const Text('Dificuldade', style: TextStyle(fontWeight: FontWeight.bold)),
            DropdownButton<String>(
              value: _dificuldadeSelecionada,
              isExpanded: true,
              items: _mapaDeDificuldade.keys.map((String key) {
                return DropdownMenuItem<String>(
                  value: key,
                  child: Text(key),
                );
              }).toList(),
              onChanged: (String? novoValor) {
                setState(() {
                  _dificuldadeSelecionada = novoValor!;
                });
              },
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _xpController,
              decoration: const InputDecoration(
                labelText: 'Valor de XP (automático)',
                border: OutlineInputBorder(),
                filled: true,
              ),
              readOnly: true, // O campo de XP não é mais editável
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: _salvarTarefa,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              child: const Text('Salvar Missão'),
            ),
          ],
        ),
      ),
    );
  }
}