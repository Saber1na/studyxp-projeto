import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/tarefa.dart';
import '../models/usuario.dart';

class ApiService {
  final String _baseUrl = "http://localhost:8080/api";

  Future<List<Tarefa>> fetchTarefas() async {
    try {
      final response = await http.get(Uri.parse('$_baseUrl/tarefas'));
      if (response.statusCode == 200) {
        if (response.bodyBytes.isEmpty) return [];
        final List<dynamic> data = jsonDecode(utf8.decode(response.bodyBytes));
        return data.map((json) => Tarefa.fromJson(json)).toList();
      } else {
        throw Exception(
          'Falha ao carregar tarefas. Código: ${response.statusCode}',
        );
      }
    } catch (e) {
      throw Exception('Erro ao conectar com a API: $e');
    }
  }

  Future<Usuario> fetchUsuario(int id) async {
    try {
      final response = await http.get(Uri.parse('$_baseUrl/usuarios/$id'));
      if (response.statusCode == 200) {
        if (response.bodyBytes.isEmpty)
          throw Exception('Resposta vazia ao carregar usuário.');
        final String responseBody = utf8.decode(response.bodyBytes);
        return Usuario.fromJson(jsonDecode(responseBody));
      } else {
        throw Exception(
          'Falha ao carregar usuário. Código: ${response.statusCode}',
        );
      }
    } catch (e) {
      throw Exception('Erro ao conectar com a API: $e');
    }
  }
}
