// lib/models/tarefa.dart

class Tarefa {
  // Campos não são 'final' para podermos mudar o status
  int id;
  String descricao;
  String status;
  int xpValor;

  Tarefa({
    required this.id,
    required this.descricao,
    required this.status,
    required this.xpValor,
  });

  // Fábrica para criar uma tarefa a partir de um JSON
  factory Tarefa.fromJson(Map<String, dynamic> json) {
    return Tarefa(
      id: json['id'] ?? 0,
      descricao: json['descricao'] ?? 'Sem descrição',
      status: json['status'] ?? 'PENDENTE',
      xpValor: json['xpValor'] ?? 0,
    );
  }

  // Método para converter uma tarefa em JSON (útil para o futuro)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'descricao': descricao,
      'status': status,
      'xpValor': xpValor,
    };
  }
}
