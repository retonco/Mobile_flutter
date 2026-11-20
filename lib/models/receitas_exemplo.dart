
import 'receita.dart';

final List<Receita> receitasExemplo = [
  Receita(
    id: 1,
    nome: 'Pizza Margherita',
    tempo: '35 min',
    dificuldade: 'Fácil',
    avaliacao: '4.6',
    imagem: 'https://cdn.dummyjson.com/recipe-images/1.webp',
    porcoes: 4,
    ingredientes: [
      'Massa de pizza',
      'Molho de tomate',
      'Muçarela',
      'Manjericão',
    ],
    instrucoes: [
      'Prepare a massa da pizza.',
      'Espalhe o molho de tomate.',
      'Adicione a muçarela.',
      'Leve ao forno até dourar.',
      'Finalize com manjericão.',
    ],
  ),

  Receita(
    id: 2,
    nome: 'Macarrão Alfredo com frango',
    tempo: '30 min',
    dificuldade: 'Fácil',
    avaliacao: '4.7',
    imagem: 'https://cdn.dummyjson.com/recipe-images/4.webp',
    porcoes: 2,
    ingredientes: [
      'Macarrão',
      'Peito de frango',
      'Creme de leite',
      'Queijo parmesão',
    ],
    instrucoes: [
      'Cozinhe o macarrão.',
      'Prepare o frango em uma panela.',
      'Adicione o creme de leite.',
      'Misture o macarrão e finalize com parmesão.',
    ],
  ),

  Receita(
    id: 3,
    nome: 'Cookies com gotas de chocolate',
    tempo: '25 min',
    dificuldade: 'Fácil',
    avaliacao: '4.9',
    imagem: 'https://cdn.dummyjson.com/recipe-images/3.webp',
    porcoes: 12,
    ingredientes: [
      'Farinha de trigo',
      'Açúcar',
      'Manteiga',
      'Gotas de chocolate',
    ],
    instrucoes: [
      'Misture os ingredientes.',
      'Adicione as gotas de chocolate.',
      'Modele os cookies.',
      'Asse até ficarem dourados.',
    ],
  ),

  Receita(
    id: 4,
    nome: 'Bruschetta de tomate',
    tempo: '20 min',
    dificuldade: 'Fácil',
    avaliacao: '4.7',
    imagem: 'https://cdn.dummyjson.com/recipe-images/7.webp',
    porcoes: 4,
    ingredientes: [
      'Pão italiano',
      'Tomate',
      'Manjericão',
      'Azeite',
    ],
    instrucoes: [
      'Corte o pão em fatias.',
      'Prepare a mistura de tomate e manjericão.',
      'Coloque sobre o pão.',
      'Finalize com azeite.',
    ],
  ),
];
