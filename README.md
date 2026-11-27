# ✨ Be Our Guest ✨

**Uma pitada de magia em cada receita!**

O **Be Our Guest** é um aplicativo de receitas desenvolvido em Flutter,
inspirado no universo de *A Bela e a Fera*, da Disney. O aplicativo
permite explorar receitas, pesquisar pratos e salvar receitas favoritas,
utilizando dados obtidos por meio de uma API.

## 🪄 Conceito e inspiração

A ideia do **Be Our Guest** surgiu a partir de uma experiência anterior
na disciplina **Desenvolvimento de Aplicativos Móveis: Prototipação**, em que desenvolvi um aplicativo de receitas inspirado no
universo Disney.

Quando o tema de receitas foi sugerido novamente,
associei imediatamente àquele projeto. Dessa vez, porém, a proposta era
desenvolver uma identidade visual mais madura e sofisticada, sem perder
a criatividade e a personalidade.

Assim nasceu o **Be Our Guest**, inspirado especialmente em *A Bela e a
Fera*. O nome faz referência à icônica canção do filme e ao convite para
compartilhar uma boa experiência à mesa.

A identidade visual combina azul-marinho, dourado e tons de creme,
criando uma atmosfera elegante, com referências ao universo Disney de
forma mais sutil.

Dessa forma, o projeto representa a evolução
de uma ideia anterior, unindo criatividade, identidade visual e
aprendizado em desenvolvimento mobile.


## 🍽️ Funcionalidades

-   **Tela inicial:** apresenta uma lista de receitas disponíveis.
-   **Pesquisa:** permite buscar receitas pelo nome.
-   **Detalhes:** exibe ingredientes, modo de preparo, tempo de preparo,
    dificuldade, avaliação e quantidade de porções.
-   **Favoritos:** permite adicionar e remover receitas de uma lista de
    favoritas.
-   **Estados da aplicação:** apresenta indicadores de carregamento,
    mensagens de erro e estados vazios.
-   **Navegação:** permite alternar entre as telas do aplicativo.

## 🛠️ Tecnologias utilizadas

-   Flutter
-   Dart
-   HTTP
-   JSON
-   API REST

## 🌐 API utilizada

Os dados das receitas são obtidos por meio da **DummyJSON API**.

Documentação: https://dummyjson.com/docs/recipes

Principais endpoints utilizados:

-   Listagem de receitas: `GET /recipes`
-   Pesquisa de receitas: `GET /recipes/search?q={termo}`

## 📁 Estrutura do projeto

``` text
lib/
├── assets/
│   ├── fonts/
│   └── images/
├── models/
│   └── receita.dart
├── services/
│   └── receita_service.dart
├── widgets/
│   ├── estado_tela.dart
│   ├── menu_inferior.dart
│   └── receita_card.dart
├── controle_receitas.dart
├── detalhes_receita.dart
├── favoritos.dart
├── get_started.dart
├── home.dart
├── main.dart
├── pesquisa.dart
└── principal.dart
```

## ⚙️ Requisitos

Para executar o projeto, é necessário ter instalado:

-   Flutter SDK
-   Dart SDK
-   Android Studio ou Visual Studio Code
-   Emulador Android ou navegador Google Chrome

## 🖥️ Como executar

1.  Clone este repositório:

    ``` bash
    git clone https://github.com/retonco/Mobile_flutter.git
    ```

2.  Acesse a pasta do projeto:

    ``` bash
    cd be_our_guest
    ```

3.  Instale as dependências:

    ``` bash
    flutter pub get
    ```

4.  Execute o aplicativo:

    ``` bash
    flutter run
    ```

Para executar diretamente no Chrome:

``` bash
flutter run -d chrome
```

## 📚 Conceitos aplicados

Durante o desenvolvimento foram trabalhados conceitos como:

- **Widgets:** componentes utilizados para construir a interface do aplicativo, como textos, botões, imagens e listas.

- **StatelessWidget:** utilizado em componentes cuja aparência não precisa mudar durante a execução.

- **StatefulWidget:** utilizado em telas que precisam atualizar sua interface conforme as ações do usuário, como a pesquisa.

- **Navegação entre telas:** realizada com `Navigator.push` e `Navigator.pop`, permitindo abrir uma tela e retornar à anterior.

- **Requisições HTTP:** utilizadas para buscar informações de receitas na API DummyJSON.

- **JSON:** formato dos dados recebidos da API, convertido em objetos Dart para utilização no aplicativo.

- **Programação assíncrona:** `async` e `await` permitem realizar operações que levam tempo, como buscar receitas na internet, sem bloquear a interface.

- **Gerenciamento de estado:** responsável por manter e atualizar informações compartilhadas entre as telas, como a lista de receitas favoritas.

- **Listas e manipulação de dados:** utilizadas para apresentar receitas, ingredientes, instruções e organizar os resultados das pesquisas.

## 🚀 Planos futuros
- Substituir a API genérica utilizada nesta versão por uma base de
  dados própria de receitas reais da Disney, com pratos associados
  aos filmes, personagens, parques e restaurantes Disney.

- Organizar as receitas em categorias e permitir pesquisas por filme,
  personagem ou tipo de prato.

- Aprimorar a experiência de navegação e apresentação dos detalhes das
  receitas.

 
  ####
------------------------------------------------------------------------
**Be Our Guest**\
*Uma pitada de magia em cada receita!* ✨
