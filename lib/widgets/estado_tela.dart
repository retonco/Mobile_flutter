
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

enum TipoEstadoTela {
  carregando,
  erro,
  vazio,
}

class EstadoTela extends StatelessWidget {
  final IconData? icone;
  final TipoEstadoTela tipo;
  final String titulo;
  final String mensagem;
  final VoidCallback? aoTentarNovamente;

  const EstadoTela({
    super.key,
    required this.tipo,
    required this.titulo,
    required this.mensagem,
    this.aoTentarNovamente,
    this.icone,
  });

  @override
  Widget build(BuildContext context) {
    const azul = Color(0xFF101F35);
    const dourado = Color(0xFFC69A55);

    Widget iconeOuIndicador;

    if (tipo == TipoEstadoTela.carregando) {
      iconeOuIndicador = const CircularProgressIndicator(
        color: dourado,
      );
    } else {
      iconeOuIndicador = Icon(
        icone ??
            (tipo == TipoEstadoTela.erro
                ? Icons.cloud_off_outlined
                : Icons.search_off),
        color: dourado,
        size: 55,
      );
    }

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            iconeOuIndicador,

            const SizedBox(height: 20),

            Text(
              titulo,
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: azul,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              mensagem,
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 14,
                color: Colors.black54,
              ),
            ),

            if (tipo == TipoEstadoTela.erro &&
                aoTentarNovamente != null) ...[
              const SizedBox(height: 20),

              ElevatedButton.icon(
                onPressed: aoTentarNovamente,
                icon: const Icon(Icons.refresh),
                label: const Text('Tentar novamente'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: azul,
                  foregroundColor: const Color(0xFFF3EBDD),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
