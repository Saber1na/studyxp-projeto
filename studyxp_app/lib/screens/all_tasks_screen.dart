import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:studyxp_app/providers/app_provider.dart';
import 'package:studyxp_app/models/tarefa.dart';

class AllTasksScreen extends StatelessWidget {
  const AllTasksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Usamos o Consumer para acessar o provider e reconstruir a tela quando os dados mudarem.
    return Consumer<AppProvider>(
      builder: (context, appProvider, child) {
        // DefaultTabController gerencia o estado das abas
        return DefaultTabController(
          length: 3, // 3 abas: Pendentes, Concluídas, Todas
          child: Column(
            children: [
              // A Barra de Abas
              Container(
                color: Theme.of(context).appBarTheme.backgroundColor,
                child: const TabBar(
                  tabs: [
                    Tab(text: 'Pendentes'),
                    Tab(text: 'Concluídas'),
                    Tab(text: 'Todas'),
                  ],
                ),
              ),
              // O Conteúdo das Abas
              Expanded(
                child: appProvider.isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : TabBarView(
                        children: [
                          _buildTaskList(context, appProvider.tarefas.where((t) => t.status == 'PENDENTE').toList(), appProvider),
                          _buildTaskList(context, appProvider.tarefas.where((t) => t.status == 'CONCLUÍDA').toList(), appProvider),
                          _buildTaskList(context, appProvider.tarefas, appProvider),
                        ],
                      ),
              ),
            ],
          ),
        );
      },
    );
  }

  // Widget reutilizável para construir cada lista de tarefas
  Widget _buildTaskList(BuildContext context, List<Tarefa> tarefas, AppProvider appProvider) {
    if (tarefas.isEmpty) {
      return const Center(child: Text('Nenhuma tarefa encontrada aqui.'));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(8.0),
      itemCount: tarefas.length,
      itemBuilder: (context, index) {
        final tarefa = tarefas[index];
        bool isConcluida = tarefa.status == 'CONCLUÍDA';

        return Card(
          margin: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 8.0),
          child: Dismissible(
            key: ValueKey(tarefa.id),
            onDismissed: (direction) async {
              try {
                await appProvider.deletarTarefa(tarefa.id);
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("${tarefa.descricao} removida!")),
                  );
                }
              } catch (e) {
                // Lidar com o erro se necessário
              }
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
                onChanged: (bool? value) {
                  appProvider.atualizarStatusTarefa(tarefa, value ?? false);
                },
              ),
              title: Text(
                tarefa.descricao,
                style: TextStyle(
                  decoration: isConcluida ? TextDecoration.lineThrough : TextDecoration.none,
                  color: isConcluida ? Colors.grey : null,
                ),
              ),
              trailing: Text('+${tarefa.xpValor} XP'),
            ),
          ),
        );
      },
    );
  }
}