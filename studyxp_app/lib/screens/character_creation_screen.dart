import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:studyxp_app/providers/app_provider.dart';
import 'package:studyxp_app/screens/avatar_builder_screen.dart';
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

              // Card do Mago
              _buildClassCard(
                context: context,
                icon: Icons.auto_stories,
                title: 'Mago do Conhecimento',
                description: 'Bônus de XP para leitura e anotações.',
                color: Colors.blue.shade300,
                onTap: () => _selectClassAndNavigate(context),
              ),
              const SizedBox(height: 16),

              // Card do Guerreiro
              _buildClassCard(
                context: context,
                icon: Icons.shield,
                title: 'Guerreiro da Disciplina',
                description: 'Bônus de XP por consistência.',
                color: Colors.red.shade300,
                onTap: () => _selectClassAndNavigate(context),
              ),
              const SizedBox(height: 16),

              // Card do Bardo
              _buildClassCard(
                context: context,
                icon: Icons.music_note,
                title: 'Bardo Social',
                description: 'Bônus de XP em missões de grupo.',
                color: Colors.green.shade300,
                onTap: () => _selectClassAndNavigate(context),
              ),
              const SizedBox(height: 16),

              // --- CLASSE PERSONALIZADA ADICIONADA AQUI ---
              _buildClassCard(
                context: context,
                icon: Icons.star_border,
                title: 'Classe Personalizada',
                description:
                    'Misture e combine características das outras classes.',
                color: Colors.purple.shade300,
                onTap: () {
                  // MUDANÇA AQUI: Navega para a nova tela de customização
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

  Widget _buildClassCard({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String description,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 4.0,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Row(
            children: [
              CircleAvatar(
                radius: 30,
                backgroundColor: color.withOpacity(0.2),
                child: Icon(icon, size: 30, color: color),
              ),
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
