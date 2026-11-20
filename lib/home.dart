
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'controle_receitas.dart';
import 'widgets/receita_card.dart';
import 'detalhes_receita.dart';

class HomePage extends StatelessWidget {
  final ControleReceitas controle;

  const HomePage({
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
        elevation: 0,
        title: const Text(
          'Be Our Guest',
          style: TextStyle(
            fontFamily: 'MagicRetro',
            fontSize: 28,
            color: Color(0xFFC69A55),
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Receitas para você',
                style: GoogleFonts.poppins(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                  color: azul,
                ),
              ),

              const SizedBox(height: 20),

              AnimatedBuilder(
                animation: controle,
                builder: (context, child) {
                  final receitas = controle.receitas;

                  return Column(
                    children: receitas.map((receita) {
                      return ReceitaCard(
                        receita: receita,
                        favorito: controle.ehFavorito(receita.id),
                        onFavoritoPressed: () {
                          controle.alternarFavorito(receita.id);
                        },
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  DetalhesReceitaPage(
                                    receita: receita,
                                    controle: controle,
                                  ),
                            ),
                          );
                        },
                      );
                    }).toList(),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
