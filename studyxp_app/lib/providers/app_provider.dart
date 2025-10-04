import 'package:flutter/material.dart';
import '../models/character_class.dart';
import '../models/tarefa.dart';
import '../models/usuario.dart';

class AppProvider extends ChangeNotifier {
  // --- ESTADO DO TEMA ---
  ThemeMode _themeMode = ThemeMode.system;
  ThemeMode get themeMode => _themeMode;
  CharacterClass? _selectedClass;
  CharacterClass? get selectedClass => _selectedClass;

  void toggleTheme() {
    _themeMode =
        _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }

  void selectClass(CharacterClass newClass) {
    _selectedClass = newClass;
    notifyListeners(); // Avisa a UI que a classe foi selecionada
    print(
      'Classe selecionada: $_selectedClass',
    ); // Para vermos no Debug Console
  }

  // --- ESTADO DOS DADOS (MOCKADOS) ---
  Usuario? _usuario = Usuario(id: 1, nome: 'Sabrina', nivel: 5, xp: 150);
  List<Tarefa> _tarefas = [
    Tarefa(
      id: 1,
      descricao: 'Revisar Conceitos de POO',
      status: 'CONCLUÍDA',
      xpValor: 50,
    ),
    Tarefa(
      id: 2,
      descricao: 'Fazer protótipo da tela de Login',
      status: 'PENDENTE',
      xpValor: 75,
    ),
    Tarefa(
      id: 3,
      descricao: 'Ler documentação do Flutter',
      status: 'PENDENTE',
      xpValor: 30,
    ),
  ];
  bool _isLoading = false;
  String _errorMessage = '';

  // Getters para os dados
  Usuario? get usuario => _usuario;
  List<Tarefa> get tarefas => _tarefas;
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;

  Future<void> fetchData() async {
    _isLoading = true;
    notifyListeners();
    await Future.delayed(const Duration(seconds: 1));
    _isLoading = false;
    notifyListeners();
  }

  Future<void> criarNovaTarefa(String descricao, int xp) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final novaTarefa = Tarefa(
      id: DateTime.now().millisecondsSinceEpoch,
      descricao: descricao,
      status: 'PENDENTE',
      xpValor: xp,
    );
    _tarefas.add(novaTarefa);
    notifyListeners();
  }

  Future<void> atualizarStatusTarefa(Tarefa tarefa, bool isConcluida) async {
    await Future.delayed(const Duration(milliseconds: 100));
    final statusNovo = isConcluida ? 'CONCLUÍDA' : 'PENDENTE';

    if (tarefa.status == 'PENDENTE' && statusNovo == 'CONCLUÍDA') {
      _usuario?.xp += tarefa.xpValor;
    } else if (tarefa.status == 'CONCLUÍDA' && statusNovo == 'PENDENTE') {
      _usuario?.xp -= tarefa.xpValor;
    }
    tarefa.status = statusNovo;
    notifyListeners();
  }

  Future<void> deletarTarefa(int id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _tarefas.removeWhere((tarefa) => tarefa.id == id);
    notifyListeners();
  }
}
