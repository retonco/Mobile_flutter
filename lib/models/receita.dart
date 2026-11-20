
class Receita {
  final int id;
  final String nome;
  final String tempo;
  final String dificuldade;
  final String avaliacao;
  final String imagem;
  final int porcoes;
  final List<String> ingredientes;
  final List<String> instrucoes;

  const Receita({
    required this.id,
    required this.nome,
    required this.tempo,
    required this.dificuldade,
    required this.avaliacao,
    required this.imagem,
    required this.porcoes,
    required this.ingredientes,
    required this.instrucoes,
  });
}
