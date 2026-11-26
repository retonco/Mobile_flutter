
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'controle_receitas.dart';
import 'services/receita_service.dart';
import 'models/receita.dart';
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

  final ReceitaService servico = ReceitaService();

  List<Receita> resultados = [];

  String termoPesquisado = '';
  bool carregando = false;
  String? erro;

  @override
  void dispose() {
    pesquisaController.dispose();
    super.dispose();
  }

  Future<void> pesquisar() async {
    final termo = pesquisaController.text.trim();

    if (termo.isEmpty || carregando) return;

    setState(() {
      termoPesquisado = termo;
      carregando = true;
      erro = null;
      resultados = [];
    });

    try {
      final receitas = await servico.pesquisarReceitas(termo);

      if (!mounted) return;

      setState(() {
        resultados = receitas;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        erro = 'Não foi possível realizar a pesquisa.';
      });
    } finally {
      if (mounted) {
        setState(() {
          carregando = false;
        });
      }
    }
  }

  void limparPesquisa() {
    setState(() {
      pesquisaController.clear();
      termoPesquisado = '';
      resultados = [];
      erro = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    const azul = Color(0xFF101F35);
    const dourado = Color(0xFFC69A55);
    const creme = Color(0xFFF3EBDD);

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
              textInputAction: TextInputAction.search,
              onSubmitted: (_) => pesquisar(),
              onChanged: (valor) {
                setState(() {});
              },
              decoration: InputDecoration(
                hintText: 'Digite o nome de uma receita',
                prefixIcon: const Icon(
                  Icons.search,
                  color: dourado,
                ),
                suffixIcon: pesquisaController.text.isNotEmpty
                    ? IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: limparPesquisa,
                )
                    : null,
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 12),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: carregando ? null : pesquisar,
                icon: const Icon(Icons.search),
                label: const Text('Pesquisar'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: azul,
                  foregroundColor: creme,
                ),
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: Builder(
                builder: (context) {
                  if (termoPesquisado.isEmpty) {
                    return const EstadoTela(
                      tipo: TipoEstadoTela.vazio,
                      icone: Icons.search,
                      titulo: 'O que vamos preparar hoje?',
                      mensagem:
                      'Digite o nome de uma receita para começar.',
                    );
                  }

                  if (carregando) {
                    return const EstadoTela(
                      tipo: TipoEstadoTela.carregando,
                      titulo: 'Buscando receitas...',
                      mensagem: 'Aguarde um instante.',
                    );
                  }

                  if (erro != null) {
                    return EstadoTela(
                      tipo: TipoEstadoTela.erro,
                      titulo: 'Ops! Algo deu errado.',
                      mensagem: erro!,
                      aoTentarNovamente: pesquisar,
                    );
                  }

                  if (resultados.isEmpty) {
                    return const EstadoTela(
                      tipo: TipoEstadoTela.vazio,
                      icone: Icons.search_off,
                      titulo: 'Nenhuma receita encontrada',
                      mensagem:
                      'Não encontramos receitas para esse nome. Tente outro termo.',
                    );
                  }

                  return AnimatedBuilder(
                    animation: widget.controle,
                    builder: (context, child) {
                      return ListView.builder(
                        itemCount: resultados.length,
                        itemBuilder: (context, index) {
                          final receita = resultados[index];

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
