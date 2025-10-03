// lib/screens/custom_class_screen.dart

import 'package:flutter/material.dart';
import 'package:studyxp_app/screens/avatar_builder_screen.dart';

// Um modelo simples para representar uma habilidade/característica
class Trait {
  final String title;
  final String description;
  final IconData icon;
  final Color color;

  Trait({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
  });
}

class CustomClassScreen extends StatefulWidget {
  const CustomClassScreen({super.key});

  @override
  State<CustomClassScreen> createState() => _CustomClassScreenState();
}

class _CustomClassScreenState extends State<CustomClassScreen> {
  // Lista de todas as habilidades disponíveis para escolha
  final List<Trait> _availableTraits = [
    Trait(
      title: 'Mente Focada',
      description: 'Bônus de XP em missões de leitura.',
      icon: Icons.auto_stories,
      color: Colors.blue.shade300,
    ),
    Trait(
      title: 'Disciplina de Aço',
      description: 'Bônus de XP por consistência diária.',
      icon: Icons.shield,
      color: Colors.red.shade300,
    ),
    Trait(
      title: 'Elo Social',
      description: 'Bônus de XP em missões de grupo.',
      icon: Icons.music_note,
      color: Colors.green.shade300,
    ),
    Trait(
      title: 'Artesão do Conhecimento',
      description: 'Ganha mais XP ao criar anotações.',
      icon: Icons.edit,
      color: Colors.blue.shade300,
    ),
    Trait(
      title: 'Sprint Final',
      description: 'Ganha bônus de XP ao completar tarefas perto do prazo.',
      icon: Icons.timer,
      color: Colors.red.shade300,
    ),
  ];

  // Lista para guardar as habilidades selecionadas
  final List<Trait> _selectedTraits = [];
  final int _selectionLimit = 2; // O usuário pode escolher até 2

  void _onTraitSelected(bool? isSelected, Trait trait) {
    setState(() {
      if (isSelected == true) {
        if (_selectedTraits.length < _selectionLimit) {
          _selectedTraits.add(trait);
        }
      } else {
        _selectedTraits.remove(trait);
      }
    });
  }

  void _navigateToAvatarBuilder() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AvatarBuilderScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Monte sua Classe'), centerTitle: true),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              'Escolha até $_selectionLimit características que mais combinam com você.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _availableTraits.length,
              itemBuilder: (context, index) {
                final trait = _availableTraits[index];
                final isSelected = _selectedTraits.contains(trait);
                final canSelectMore = _selectedTraits.length < _selectionLimit;

                return CheckboxListTile(
                  title: Text(trait.title),
                  subtitle: Text(trait.description),
                  secondary: Icon(trait.icon, color: trait.color, size: 30),
                  value: isSelected,
                  // Desabilita o checkbox se o limite foi atingido e o item não está selecionado
                  onChanged:
                      (canSelectMore || isSelected)
                          ? (bool? value) => _onTraitSelected(value, trait)
                          : null,
                );
              },
            ),
          ),
          // Botão para continuar, só fica ativo quando o usuário escolhe o número certo de habilidades
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton(
              onPressed:
                  _selectedTraits.length == _selectionLimit
                      ? _navigateToAvatarBuilder
                      : null,
              style: ElevatedButton.styleFrom(
                minimumSize: const Size.fromHeight(50), // Botão grande
              ),
              child: Text(
                'Continuar (${_selectedTraits.length}/$_selectionLimit)',
              ),
            ),
          ),
        ],
      ),
    );
  }
}
