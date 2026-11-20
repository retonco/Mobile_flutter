
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'controle_receitas.dart';
import 'widgets/receita_card.dart';
import 'detalhes_receita.dart';
import 'widgets/estado_tela.dart';

class PesquisaPage extends StatefulWidget {
  final ControleReceitas controle;

  const PesquisaPage({
    super.key,
    required this.controle,
  });

  @override
  State<PesquisaPage> createState() => _PesquisaPageState();
}

class _PesquisaPageState extends State<PesquisaPage> {
  final TextEditingController pesquisaController =
  TextEditingController();

  String termoPesquisado = '';

  @override
  void dispose() {
    pesquisaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const azul = Color(0xFF101F35);
    const dourado = Color(0xFFC69A55);
    const creme = Color(0xFFF3EBDD);

    final semResultados = termoPesquisado.isNotEmpty &&
        !widget.controle.receitas.any((receita) {
          return receita.nome.toLowerCase().contains(
            termoPesquisado.toLowerCase(),
          );
        });

    return Scaffold(
      backgroundColor: creme,
      appBar: AppBar(
        backgroundColor: azul,
        title: Text(
          'Buscar receitas',
          style: GoogleFonts.poppins(
            color: dourado,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: pesquisaController,
              decoration: InputDecoration(
                hintText: 'Digite o nome de uma receita',

                prefixIcon: const Icon(
                  Icons.search,
                  color: dourado,
                ),

                suffixIcon: semResultados
                    ? IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () {
                    setState(() {
                      pesquisaController.clear();
                      termoPesquisado = '';
                    });
                  },
                )
                    : null,

                filled: true,
                fillColor: Colors.white,

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),

              onChanged: (valor) {
                setState(() {
                  termoPesquisado = valor.trim();
                });
              },
            ),

            const SizedBox(height: 20),

            Expanded(
              child: AnimatedBuilder(
                animation: widget.controle,

                builder: (context, child) {
                  final receitas = termoPesquisado.isEmpty
                      ? []
                      : widget.controle.receitas.where((receita) {
                    return receita.nome.toLowerCase().contains(
                      termoPesquisado.toLowerCase(),
                    );
                  }).toList();

                  // Estado inicial: busca vazia
                  if (termoPesquisado.isEmpty) {
                    return const EstadoTela(
                      tipo: TipoEstadoTela.vazio,
                      icone: Icons.search,
                      titulo: 'O que vamos preparar hoje?',
                      mensagem:
                      'Digite o nome de uma receita para começar.',
                    );
                  }

                  // Estado: nenhum resultado
                  if (receitas.isEmpty) {
                    return const EstadoTela(
                      tipo: TipoEstadoTela.vazio,
                      icone: Icons.search_off,
                      titulo: 'Nenhuma receita encontrada',
                      mensagem:
                      'Não encontramos receitas para esse nome. \nTente outro termo.',
                    );
                  }

                  // Estado: receitas encontradas
                  return ListView.builder(
                    itemCount: receitas.length,

                    itemBuilder: (context, index) {
                      final receita = receitas[index];

                      return ReceitaCard(
                        receita: receita,
                        favorito: widget.controle.ehFavorito(
                          receita.id,
                        ),
                        onFavoritoPressed: () {
                          widget.controle.alternarFavorito(
                            receita.id,
                          );
                        },
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  DetalhesReceitaPage(
                                    receita: receita,
                                    controle: widget.controle,
                                  ),
                            ),
                          );
                        },
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
