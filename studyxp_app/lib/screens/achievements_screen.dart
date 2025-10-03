import 'package:flutter/material.dart';

// Modelo simples para representar uma conquista (para nosso modo mock)
class Achievement {
  final String title;
  final String description;
  final IconData icon;
  final bool isUnlocked;

  Achievement({
    required this.title,
    required this.description,
    required this.icon,
    this.isUnlocked = false,
  });
}

// Nossa lista de dados "mockados" para as conquistas
final List<Achievement> achievementsList = [
  Achievement(title: 'Iniciante', description: 'Complete sua primeira tarefa e comece sua jornada.', icon: Icons.school_outlined, isUnlocked: true),
  Achievement(title: 'Curioso', description: 'Adicione 10 tarefas ao seu plano de estudos.', icon: Icons.lightbulb_outline, isUnlocked: true),
  Achievement(title: 'Em Órbita', description: 'Complete um total de 50 tarefas.', icon: Icons.rocket_launch_outlined, isUnlocked: true),
  Achievement(title: 'Finalizador', description: 'Alcance a marca de 100 tarefas concluídas.', icon: Icons.check_circle_outline, isUnlocked: true),
  Achievement(title: 'Mestre da Semana', description: 'Complete todas as tarefas planejadas para uma semana.', icon: Icons.calendar_view_week_outlined, isUnlocked: false),
  Achievement(title: 'Foco Total', description: 'Acumule 5 horas no timer Pomodoro.', icon: Icons.timer_outlined, isUnlocked: false),
  Achievement(title: 'Invencível', description: 'Mantenha uma sequência de 7 dias completando ao menos uma tarefa por dia.', icon: Icons.local_fire_department_outlined, isUnlocked: false),
  Achievement(title: 'Mente Brilhante', description: 'Acumule um total de 10.000 XP.', icon: Icons.star_outline, isUnlocked: false),
];


class AchievementsScreen extends StatelessWidget {
  const AchievementsScreen({super.key});

  // Função para exibir o Dialog de Detalhes
  void _showAchievementDetailsDialog(BuildContext context, Achievement achievement) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: Row(
            children: [
              Icon(
                achievement.icon, 
                color: achievement.isUnlocked ? Colors.amber : Colors.grey,
                size: 28,
              ),
              const SizedBox(width: 10),
              Text(achievement.title),
            ],
          ),
          content: Text(
            achievement.isUnlocked 
              ? achievement.description 
              : '??? (Continue estudando para desbloquear)',
            textAlign: TextAlign.center,
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Fechar'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // GridView.builder é eficiente para criar grades com muitos itens.
    return GridView.builder(
      padding: const EdgeInsets.all(16.0),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, // 2 colunas
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 1, // Itens quadrados
      ),
      itemCount: achievementsList.length,
      itemBuilder: (context, index) {
        final achievement = achievementsList[index];
        return _buildAchievementCard(context, achievement, () {
          _showAchievementDetailsDialog(context, achievement);
        });
      },
    );
  }

  // Widget auxiliar para construir cada cartão de conquista
  Widget _buildAchievementCard(BuildContext context, Achievement achievement, VoidCallback onTap) {
    final color = achievement.isUnlocked 
        ? Theme.of(context).colorScheme.onSurface
        : Colors.grey[600];
    
    final iconColor = achievement.isUnlocked ? Colors.amber : Colors.grey[400];
    
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Card(
        elevation: achievement.isUnlocked ? 4 : 1,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(achievement.icon, size: 48, color: iconColor),
              const SizedBox(height: 8),
              Text(
                achievement.title,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 4),
              Text(
                achievement.description,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Colors.grey[600],
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}