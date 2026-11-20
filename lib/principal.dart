
import 'package:flutter/material.dart';
import 'controle_receitas.dart';
import 'home.dart';
import 'pesquisa.dart';
import 'favoritos.dart';
import 'widgets/menu_inferior.dart';

class Principal extends StatefulWidget {
  const Principal({super.key});

  @override
  State<Principal> createState() => _PrincipalState();
}

class _PrincipalState extends State<Principal> {
  final ControleReceitas controle = ControleReceitas();

  int indiceAtual = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: indiceAtual,
        children: [
          HomePage(controle: controle),
          PesquisaPage(controle: controle),
          FavoritosPage(controle: controle),
        ],
      ),
      bottomNavigationBar: MenuInferior(
        indiceAtual: indiceAtual,
        aoSelecionar: (indice) {
          setState(() {
            indiceAtual = indice;
          });
        },
      ),
    );
  }
}
