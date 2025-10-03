// lib/screens/dashboard_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:studyxp_app/providers/app_provider.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Usamos o Consumer para que a tela se reconstrua automaticamente quando os dados no AppProvider mudarem.
    return Consumer<AppProvider>(
      builder: (context, appProvider, child) {
        // Mostra um indicador de carregamento enquanto busca os dados
        if (appProvider.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        // Mostra uma mensagem de erro se a busca falhar
        if (appProvider.errorMessage.isNotEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                'Erro ao carregar dados: ${appProvider.errorMessage}',
                textAlign: TextAlign.center,
              ),
            ),
          );
        }

        // Constrói a tela principal quando os dados estão prontos
        return RefreshIndicator(
          onRefresh:
              () => appProvider.fetchData(), // Permite "puxar para atualizar"
          child: SingleChildScrollView(
            physics:
                const AlwaysScrollableScrollPhysics(), // Garante que o scroll sempre funcione
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Saudação
                Text(
                  'Boa noite, ${appProvider.usuario?.nome ?? 'Usuário'}!',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),

                // Card de Tarefas
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Tarefas Diárias',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 10),
                        _buildTarefasContent(context, appProvider),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Card de Perfil
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const CircleAvatar(
                          radius: 30,
                          child: Icon(Icons.person, size: 30),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          appProvider.usuario?.nome ?? '',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        Text(
                          'Nível ${appProvider.usuario?.nivel ?? 1}',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'XP',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 4),
                        LinearProgressIndicator(
                          value:
                              (appProvider.usuario?.xp ?? 0) /
                              500.0, // Exemplo: 500 XP para o próximo nível
                          minHeight: 8,
                          borderRadius: BorderRadius.circular(5),
                          backgroundColor:
                              Theme.of(
                                context,
                              ).colorScheme.surfaceContainerHighest,
                          color: Colors.green,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${appProvider.usuario?.xp ?? 0} / 500 XP',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ),
                // Adicione os outros cards (Recompensas, Conquistas) aqui se desejar
              ],
            ),
          ),
        );
      },
    );
  }

  // Widget auxiliar para construir a lista de tarefas
  Widget _buildTarefasContent(BuildContext context, AppProvider appProvider) {
    if (appProvider.tarefas.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 24.0),
          child: Text('Nenhuma tarefa para hoje!'),
        ),
      );
    }
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: appProvider.tarefas.length,
      itemBuilder: (context, index) {
        final tarefa = appProvider.tarefas[index];
        bool isConcluida = tarefa.status == 'CONCLUÍDA';
        return Dismissible(
          key: Key(tarefa.id.toString()),
          onDismissed: (direction) {
            appProvider.deletarTarefa(tarefa.id);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("${tarefa.descricao} removida!")),
            );
          },
          background: Container(
            color: Colors.red.withOpacity(0.8),
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.only(right: 20.0),
            child: const Icon(Icons.delete, color: Colors.white),
          ),
          child: ListTile(
            leading: Checkbox(
              value: isConcluida,
              onChanged: (value) {
                appProvider.atualizarStatusTarefa(tarefa, value ?? false);
              },
            ),
            title: Text(
              tarefa.descricao,
              style: TextStyle(
                decoration:
                    isConcluida
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
                color: isConcluida ? Colors.grey : null,
              ),
            ),
            trailing: Text('+${tarefa.xpValor} XP'),
          ),
        );
      },
    );
  }
}
