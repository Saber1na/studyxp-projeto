// lib/models/usuario.dart

class Usuario {
  final int id;
  final String nome;
  final int nivel;
  int xp; // Não é 'final' para que possamos atualizar o XP

  Usuario({
    required this.id,
    required this.nome,
    required this.nivel,
    required this.xp,
  });

  // Fábrica para criar um usuário a partir de um JSON (útil para o futuro)
  factory Usuario.fromJson(Map<String, dynamic> json) {
    return Usuario(
      id: json['id'] ?? 0,
      nome: json['nome'] ?? 'Usuário',
      nivel: json['nivel'] ?? 1,
      xp: json['xp'] ?? 0,
    );
  }
  
}
