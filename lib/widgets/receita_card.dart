
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/receita.dart';

class ReceitaCard extends StatelessWidget {
  final Receita receita;
  final VoidCallback onTap;
  final bool favorito;
  final VoidCallback onFavoritoPressed;

  const ReceitaCard({
    super.key,
    required this.receita,
    required this.onTap,
    required this.favorito,
    required this.onFavoritoPressed,
  });

  @override
  Widget build(BuildContext context) {
    const azul = Color(0xFF101F35);
    const dourado = Color(0xFFC69A55);
    const creme = Color(0xFFFFFCF5);

    return Card(
      color: creme,
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: dourado, width: 0.5),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  receita.imagem,
                  width: 100,
                  height: 100,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: 100,
                      height: 100,
                      color: const Color(0xFFE7DDC9),
                      child: const Icon(
                        Icons.restaurant,
                        color: azul,
                        size: 35,
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      receita.nome,
                      style: GoogleFonts.poppins(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: azul,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Text(
                      '${receita.tempo} • ${receita.dificuldade}',
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: Colors.black54,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Row(
                      children: [
                        const Icon(
                          Icons.star,
                          color: dourado,
                          size: 18,
                        ),

                        const SizedBox(width: 4),

                        Text(
                          receita.avaliacao,
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            color: azul,
                          ),
                        ),

                        const Spacer(),

                        IconButton(
                          onPressed: onFavoritoPressed,
                          icon: Icon(
                            favorito
                                ? Icons.favorite
                                : Icons.favorite_border,
                            color: dourado,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
