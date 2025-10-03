import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:studyxp_app/providers/app_provider.dart';
import 'package:studyxp_app/screens/achievements_screen.dart';
import 'package:studyxp_app/screens/all_tasks_screen.dart';
import 'package:studyxp_app/screens/dashboard_screen.dart';
import 'package:studyxp_app/screens/profile_screen.dart';
import 'package:studyxp_app/screens/add_task_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  static const List<Widget> _screens = [
    DashboardScreen(),
    AllTasksScreen(),
    AchievementsScreen(),
    ProfileScreen(),
  ];

  static const List<String> _titles = [
    'StudyXp',
    'Todas as Tarefas',
    'Conquistas',
    'Perfil',
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _navegarParaAdicionarTarefa(BuildContext context) async {
    final appProvider = Provider.of<AppProvider>(context, listen: false);

    final resultado = await Navigator.push<Map<String, dynamic>>(
      context,
      MaterialPageRoute(builder: (context) => const AddTaskScreen()),
    );

    if (resultado != null) {
      try {
        await appProvider.criarNovaTarefa(
          resultado['descricao'],
          resultado['xp'],
        );
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(e.toString())));
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final appProvider = Provider.of<AppProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _titles[_selectedIndex],
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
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
          IconButton(
            icon: const Icon(Icons.notifications_none_outlined),
            onPressed: () {},
          ),
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: CircleAvatar(
              backgroundColor: Theme.of(context).colorScheme.secondaryContainer,
              child: Icon(
                Icons.person,
                color: Theme.of(context).colorScheme.onSecondaryContainer,
              ),
            ),
          ),
        ],
      ),
      body: IndexedStack(index: _selectedIndex, children: _screens),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _navegarParaAdicionarTarefa(context),
        backgroundColor: Colors.deepPurple,
        child: const Icon(Icons.add, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 8.0,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItem(icon: Icons.home, index: 0, label: 'Início'),
            _buildNavItem(icon: Icons.assignment, index: 1, label: 'Tarefas'),
            const SizedBox(width: 48),
            _buildNavItem(
              icon: Icons.emoji_events,
              index: 2,
              label: 'Conquistas',
            ),
            _buildNavItem(icon: Icons.person, index: 3, label: 'Perfil'),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required int index,
    required String label,
  }) {
    return IconButton(
      icon: Icon(
        icon,
        color: _selectedIndex == index ? Colors.deepPurple : Colors.grey,
      ),
      onPressed: () => _onItemTapped(index),
      tooltip: label,
    );
  }
}
