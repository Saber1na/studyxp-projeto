import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:studyxp_app/providers/app_provider.dart';
import 'package:studyxp_app/models/character_class.dart'; // <-- 1. ADICIONE ESTA IMPORTAÇÃO

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  // <-- 2. ADICIONE ESTA FUNÇÃO AUXILIAR AQUI
  String _getClassName(CharacterClass? characterClass) {
    switch (characterClass) {
      case CharacterClass.mago:
        return 'Mago do Conhecimento';
      case CharacterClass.guerreiro:
        return 'Guerreiro da Disciplina';
      case CharacterClass.bardo:
        return 'Bardo Social';
      case CharacterClass.personalizada:
        return 'Classe Personalizada';
      default:
        return 'Classe não definida';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AppProvider>(
      builder: (context, appProvider, child) {
        final usuario = appProvider.usuario;

        return SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // --- Seção do Avatar e Nível ---
              Stack(
                alignment: Alignment.center,
                children: [
                  CircleAvatar(
                    radius: 70,
                    backgroundColor: Theme.of(
                      context,
                    ).colorScheme.primary.withOpacity(0.1),
                    child: const Icon(
                      Icons.person,
                      size: 70,
                      color: Colors.deepPurple,
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.amber,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: Theme.of(context).colorScheme.surface,
                          width: 2,
                        ),
                      ),
                      child: Text(
                        'Nv ${usuario?.nivel ?? 1}',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: Colors.black87,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                usuario?.nome ?? 'Herói Desconhecido',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),

              // <-- 3. ADICIONE ESTE WIDGET DE TEXTO AQUI
              Text(
                _getClassName(appProvider.selectedClass),
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: Colors.deepPurple,
                  fontWeight: FontWeight.bold,
                ),
              ),

              // --- FIM DA ADIÇÃO ---
              const SizedBox(height: 24),

              // --- Barra de Progresso de XP ---
              Card(
                margin: const EdgeInsets.symmetric(horizontal: 10),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Text(
                        'Próximo Nível',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 10),
                      LinearProgressIndicator(
                        value: (usuario?.xp ?? 0) / 500.0,
                        minHeight: 12,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${usuario?.xp ?? 0} / 500 XP',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // --- Opções de Configuração/Gerais ---
              _buildProfileOption(
                context,
                icon: Icons.edit_outlined,
                title: 'Editar Avatar',
                onTap: () {},
              ),
              _buildProfileOption(
                context,
                icon: Icons.settings_outlined,
                title: 'Configurações',
                onTap: () {},
              ),
              _buildProfileOption(
                context,
                icon: Icons.logout,
                title: 'Sair da Conta',
                color: Colors.red.shade400,
                onTap: () {},
              ),
            ],
          ),
        );
      },
    );
  }

  // Widget auxiliar para as opções de perfil
  Widget _buildProfileOption(
    BuildContext context, {
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    Color? color,
  }) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 10),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 20.0),
          child: Row(
            children: [
              Icon(icon, color: color ?? Theme.of(context).colorScheme.primary),
              const SizedBox(width: 20),
              Expanded(
                child: Text(
                  title,
                  style: Theme.of(
                    context,
                  ).textTheme.titleMedium?.copyWith(color: color),
                ),
              ),
              Icon(
                Icons.arrow_forward_ios,
                size: 18,
                color: color ?? Colors.grey[400],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
