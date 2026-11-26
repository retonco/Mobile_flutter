# ✨ Be Our Guest

**Uma pitada de magia em cada receita!**

O **Be Our Guest** é um aplicativo de receitas desenvolvido em Flutter,
inspirado no universo de *A Bela e a Fera*, da Disney. O aplicativo
permite explorar receitas, pesquisar pratos e salvar receitas favoritas,
utilizando dados obtidos por meio de uma API.

## ✨ Conceito e inspiração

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

## 🚀 Como executar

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

-   Widgets e composição de interfaces.
-   `StatefulWidget` e `StatelessWidget`.
-   Navegação entre telas.
-   Requisições HTTP e consumo de API.
-   Conversão de dados JSON.
-   Programação assíncrona com `async` e `await`.
-   Gerenciamento de estado.
-   Listas e manipulação de dados.

------------------------------------------------------------------------

**Be Our Guest**\
*Uma pitada de magia em cada receita!* ✨
