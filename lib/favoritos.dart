
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'controle_receitas.dart';
import 'widgets/receita_card.dart';
import 'detalhes_receita.dart';

class FavoritosPage extends StatelessWidget {
  final ControleReceitas controle;

  const FavoritosPage({
    super.key,
    required this.controle,
  });

  @override
  Widget build(BuildContext context) {
    const azul = Color(0xFF101F35);
    const creme = Color(0xFFF3EBDD);

    return Scaffold(
      backgroundColor: creme,
      appBar: AppBar(
        backgroundColor: azul,
        title: Text(
          'Minhas receitas favoritas',
          style: GoogleFonts.poppins(
            color: const Color(0xFFC69A55),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: AnimatedBuilder(
        animation: controle,
        builder: (context, child) {
          final favoritos = controle.favoritos;

          if (favoritos.isEmpty) {
            return Center(
              child: Text(
                'Você ainda não tem receitas favoritas.',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(color: azul),
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: favoritos.length,
            itemBuilder: (context, index) {
              final receita = favoritos[index];

              return ReceitaCard(
                receita: receita,
                favorito: true,
                onFavoritoPressed: () {
                  controle.alternarFavorito(receita.id);
                },
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DetalhesReceitaPage(
                        receita: receita,
                        controle: controle,
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
