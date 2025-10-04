// lib/screens/character_creation_screen.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:studyxp_app/providers/app_provider.dart';
import 'package:studyxp_app/screens/avatar_builder_screen.dart';
import 'package:studyxp_app/models/character_class.dart';
import 'package:studyxp_app/screens/custom_class_screen.dart';

class CharacterCreationScreen extends StatelessWidget {
  const CharacterCreationScreen({super.key});

  void _selectClassAndNavigate(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AvatarBuilderScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final appProvider = Provider.of<AppProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Crie seu Herói do Estudo'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(
              appProvider.themeMode == ThemeMode.dark
                  ? Icons.wb_sunny_outlined
                  : Icons.mode_night_outlined,
            ),
            onPressed: () => appProvider.toggleTheme(),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Escolha sua Classe',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 8),
              Text(
                'Sua classe oferece bônus para diferentes estilos de estudo.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 32),

              _buildClassCard(
                context: context,
                imageAsset: 'assets/images/mago.png',
                title: 'Mago do Conhecimento',
                description: 'Bônus de XP para leitura e anotações.',
                onTap: () {
                  appProvider.selectClass(CharacterClass.mago);
                  _selectClassAndNavigate(context);
                },
              ),
              const SizedBox(height: 16),

              _buildClassCard(
                context: context,
                imageAsset: 'assets/images/guerreiro.png',
                title: 'Guerreiro da Disciplina',
                description: 'Bônus de XP por consistência.',
                onTap: () {
                  appProvider.selectClass(CharacterClass.guerreiro);
                  _selectClassAndNavigate(context);
                },
              ),
              const SizedBox(height: 16),

              _buildClassCard(
                context: context,
                imageAsset: 'assets/images/bardo.png',
                title: 'Bardo Social',
                description: 'Bônus de XP em missões de grupo.',
                onTap: () {
                  appProvider.selectClass(CharacterClass.bardo);
                  _selectClassAndNavigate(context);
                },
              ),
              const SizedBox(height: 16),
              
              _buildClassCard(
                context: context,
                imageAsset: 'assets/images/personalizado.png',
                title: 'Classe Personalizada',
                description: 'Misture e combine características.',
                onTap: () {
                  appProvider.selectClass(CharacterClass.personalizada);

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const CustomClassScreen(),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --- WIDGET AUXILIAR ATUALIZADO PARA USAR IMAGENS ---
  Widget _buildClassCard({
    required BuildContext context,
    required String imageAsset,
    required String title,
    required String description,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 4.0,
      clipBehavior: Clip.antiAlias, // Garante que o InkWell siga as bordas arredondadas
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Row(
            children: [
              // --- MUDANÇA PRINCIPAL: DE ÍCONE PARA IMAGEM ---
              SizedBox(
                width: 70, // Aumenta um pouco o espaço para a imagem
                height: 70,
                child: Image.asset(imageAsset, fit: BoxFit.contain),
              ),
              // --- FIM DA MUDANÇA ---
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }
}