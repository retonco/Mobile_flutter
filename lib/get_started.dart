
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'principal.dart';

class GetStartedPage extends StatelessWidget {
  const GetStartedPage({super.key});

  @override
  Widget build(BuildContext context) {
    const azul = Color(0xFF0A1C31);
    const dourado = Color(0xFFC69A55);
    const creme = Color(0xFFF3EBDD);


    return Scaffold(
      backgroundColor: azul,
      body: Stack(
        children: [
          // Fundo estrelado
          const Positioned.fill(
            child: CustomPaint(
              painter: EstrelasPainter(),
            ),
          ),

          // Conteúdo da tela
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 480),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 28,
                      vertical: 24,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Image.asset(
                          'lib/assets/images/mosaico_be_our_guest.png',
                          height: 270,
                          fit: BoxFit.contain,
                        ),

                        const SizedBox(height: 28),

                        const Text(
                          'Be Our Guest',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'MagicRetro',
                            fontSize: 38,
                            color: dourado,
                          ),
                        ),

                        const SizedBox(height: 16),

                        Text(
                          'Uma pitada de magia em cada receita.',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.poppins(
                            fontSize: 15,
                            color: creme,
                          ),
                        ),

                        const SizedBox(height: 40),

                        SizedBox(
                          width: double.infinity,
                          height: 58,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                  const Principal(),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: dourado,
                              foregroundColor: azul,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'Vamos começar!',
                                  style: GoogleFonts.poppins(
                                    fontSize: 17,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                const Icon(Icons.arrow_forward),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );

  }
}


class EstrelasPainter extends CustomPainter {
  const EstrelasPainter();

  @override
  void paint(Canvas canvas, Size size) {
    const dourado = Color(0xFFC69A55);
    const creme = Color(0xFFF3EBDD);

    final estrelas = [
      [0.08, 0.08, 3.0],
      [0.22, 0.13, 5.0],
      [0.42, 0.06, 2.5],
      [0.72, 0.10, 4.0],
      [0.91, 0.17, 3.0],
      [0.12, 0.29, 2.5],
      [0.88, 0.34, 4.0],
      [0.05, 0.49, 4.0],
      [0.95, 0.53, 2.5],
      [0.16, 0.68, 3.0],
      [0.83, 0.72, 5.0],
      [0.06, 0.85, 3.0],
      [0.28, 0.91, 4.0],
      [0.70, 0.88, 3.0],
      [0.94, 0.94, 4.0],
    ];

    for (final estrela in estrelas) {
      final x = estrela[0] * size.width;
      final y = estrela[1] * size.height;
      final raio = estrela[2];

      final paint = Paint()
        ..color = dourado.withValues(alpha: 0.85);

      // Brilho central
      canvas.drawCircle(
        Offset(x, y),
        raio * 0.35,
        Paint()..color = creme,
      );

      // Pontas da estrela
      final path = Path()
        ..moveTo(x, y - raio * 2)
        ..lineTo(x + raio * 0.35, y - raio * 0.35)
        ..lineTo(x + raio * 2, y)
        ..lineTo(x + raio * 0.35, y + raio * 0.35)
        ..lineTo(x, y + raio * 2)
        ..lineTo(x - raio * 0.35, y + raio * 0.35)
        ..lineTo(x - raio * 2, y)
        ..lineTo(x - raio * 0.35, y - raio * 0.35)
        ..close();

      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
