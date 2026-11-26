
import 'package:flutter/material.dart';
import 'models/receita.dart';
import 'services/receita_service.dart';

class ControleReceitas extends ChangeNotifier {
  final ReceitaService _servico = ReceitaService();

  List<Receita> receitas = [];
  final Set<int> _favoritos = {};

  bool carregando = false;
  bool carregada = false;
  String? erro;

  Future<void> carregarReceitas() async {
    if (carregando || carregada) return;

    carregando = true;
    erro = null;
    notifyListeners();

    try {
      receitas = await _servico.buscarReceitas();
      carregada = true;
    } catch (e) {
      erro = 'Não foi possível carregar as receitas.';
    } finally {
      carregando = false;
      notifyListeners();
    }
  }

  List<Receita> get favoritos {
    return receitas
        .where((receita) => _favoritos.contains(receita.id))
        .toList();
  }

  bool ehFavorito(int id) {
    return _favoritos.contains(id);
  }

  void alternarFavorito(int id) {
    if (_favoritos.contains(id)) {
      _favoritos.remove(id);
    } else {
      _favoritos.add(id);
    }

    notifyListeners();
  }
}
