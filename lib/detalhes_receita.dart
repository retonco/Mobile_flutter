
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'models/receita.dart';
import 'controle_receitas.dart';

class DetalhesReceitaPage extends StatelessWidget {
  final Receita receita;
  final ControleReceitas controle;

  const DetalhesReceitaPage({
    super.key,
    required this.receita,
    required this.controle,
  });

  @override
  Widget build(BuildContext context) {
    const azul = Color(0xFF101F35);
    const dourado = Color(0xFFC69A55);
    const creme = Color(0xFFF3EBDD);

    return Scaffold(
      backgroundColor: creme,
      appBar: AppBar(
        backgroundColor: azul,
        iconTheme: const IconThemeData(color: creme),
        title: Text(
          'Detalhes da receita',
          style: GoogleFonts.poppins(
            color: dourado,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          AnimatedBuilder(
            animation: controle,
            builder: (context, child) {
              final favorito = controle.ehFavorito(receita.id);

              return IconButton(
                onPressed: () {
                  controle.alternarFavorito(receita.id);
                },
                icon: Icon(
                  favorito ? Icons.favorite : Icons.favorite_border,
                  color: dourado,
                ),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: receita.imagem.isNotEmpty
                    ? Image.network(
                  receita.imagem,
                  width: double.infinity,
                  height: 220,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 220,
                      color: const Color(0xFFE7DDC9),
                      child: const Center(
                        child: Icon(
                          Icons.restaurant,
                          size: 50,
                        ),
                      ),
                    );
                  },
                )
                    : Container(
                  height: 220,
                  color: const Color(0xFFE7DDC9),
                  child: const Center(
                    child: Icon(
                      Icons.restaurant,
                      size: 50,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Text(
                receita.nome,
                style: GoogleFonts.poppins(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                  color: azul,
                ),
              ),

              const SizedBox(height: 10),

              Text.rich(
                TextSpan(
                  style: GoogleFonts.poppins(color: azul),
                  children: [
                    const TextSpan(
                      text: 'Tempo: ',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    TextSpan(text: receita.tempo),
                  ],
                ),
              ),

              Text.rich(
                TextSpan(
                  style: GoogleFonts.poppins(color: azul),
                  children: [
                    const TextSpan(
                      text: 'Dificuldade: ',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    TextSpan(text: receita.dificuldade),
                  ],
                ),
              ),

              Text.rich(
                TextSpan(
                  style: GoogleFonts.poppins(color: azul),
                  children: [
                    const TextSpan(
                      text: 'Avaliação: ',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    TextSpan(text: receita.avaliacao),
                  ],
                ),
              ),

              Text.rich(
                TextSpan(
                  style: GoogleFonts.poppins(color: azul),
                  children: [
                    const TextSpan(
                      text: 'Porções: ',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    TextSpan(text: '${receita.porcoes}'),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              Text(
                'Ingredientes',
                style: GoogleFonts.poppins(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                  color: azul,
                ),
              ),

              const SizedBox(height: 8),

              if (receita.ingredientes.isEmpty)
                Text(
                  'Ingredientes não disponíveis.',
                  style: GoogleFonts.poppins(color: azul),
                )
              else
                ...receita.ingredientes.map(
                      (ingrediente) => Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Text(
                      '• $ingrediente',
                      style: GoogleFonts.poppins(color: azul),
                    ),
                  ),
                ),

              const SizedBox(height: 24),

              Text(
                'Modo de preparo',
                style: GoogleFonts.poppins(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                  color: azul,
                ),
              ),

              const SizedBox(height: 8),

              if (receita.instrucoes.isEmpty)
                Text(
                  'Instruções não disponíveis.',
                  style: GoogleFonts.poppins(color: azul),
                )
              else
                ...receita.instrucoes.asMap().entries.map(
                      (item) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Text(
                      '${item.key + 1}. ${item.value}',
                      style: GoogleFonts.poppins(color: azul),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
