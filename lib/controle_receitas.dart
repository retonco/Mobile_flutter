
import 'package:flutter/material.dart';
import 'models/receita.dart';
import 'models/receitas_exemplo.dart';

class ControleReceitas extends ChangeNotifier {
  final List<Receita> receitas = receitasExemplo;

  final Set<int> _favoritos = {};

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
