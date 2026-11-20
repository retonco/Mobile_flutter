
import 'package:flutter/material.dart';

class MenuInferior extends StatelessWidget {
  final int indiceAtual;
  final Function(int) aoSelecionar;

  const MenuInferior({
    super.key,
    required this.indiceAtual,
    required this.aoSelecionar,
  });

  @override
  Widget build(BuildContext context) {
    const azul = Color(0xFF101F35);
    const dourado = Color(0xFFC69A55);
    const creme = Color(0xFFF3EBDD);

    return BottomNavigationBar(
      currentIndex: indiceAtual,
      onTap: aoSelecionar,
      backgroundColor: azul,
      selectedItemColor: dourado,
      unselectedItemColor: creme,
      type: BottomNavigationBarType.fixed,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home_outlined),
          label: 'Início',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.search),
          label: 'Buscar',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.favorite_border),
          label: 'Favoritos',
        ),
      ],
    );
  }
}
