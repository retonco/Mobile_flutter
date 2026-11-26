
import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/receita.dart';

class ReceitaService {
  final String url = 'https://dummyjson.com/recipes';

  Future<List<Receita>> buscarReceitas() async {
    final resposta = await http.get(Uri.parse(url));

    return _processarResposta(resposta);
  }

  Future<List<Receita>> pesquisarReceitas(String termo) async {
    final consulta = termo.trim();

    if (consulta.isEmpty) {
      return [];
    }

    final uri = Uri.parse('$url/search').replace(
      queryParameters: {'q': consulta},
    );

    final resposta = await http.get(uri);

    return _processarResposta(resposta);
  }

  List<Receita> _processarResposta(http.Response resposta) {
    if (resposta.statusCode != 200) {
      throw Exception('Não foi possível carregar as receitas.');
    }

    final dados = jsonDecode(resposta.body);

    if (dados is! Map<String, dynamic> ||
        dados['recipes'] is! List) {
      throw Exception('Formato de resposta inválido.');
    }

    final lista = dados['recipes'] as List;

    return lista.map((item) {
      if (item is! Map<String, dynamic> ||
          item['id'] is! int ||
          item['name'] is! String) {
        throw Exception('Dados de receita inválidos.');
      }

      final preparo = item['prepTimeMinutes'];
      final cozimento = item['cookTimeMinutes'];

      final tempo = preparo is num && cozimento is num
          ? '${preparo + cozimento} minutos'
          : 'Não informado';

      return Receita(
        id: item['id'],
        nome: item['name'],
        tempo: tempo,
        dificuldade: item['difficulty'] is String
            ? item['difficulty']
            : 'Não informada',
        avaliacao: item['rating'] is num
            ? (item['rating'] as num).toStringAsFixed(1)
            : 'Sem avaliação',
        imagem: item['image'] is String ? item['image'] : '',
        porcoes: item['servings'] is int ? item['servings'] : 0,
        ingredientes: item['ingredients'] is List
            ? List<String>.from(item['ingredients'])
            : [],
        instrucoes: item['instructions'] is List
            ? List<String>.from(item['instructions'])
            : [],
      );
    }).toList();
  }
}
