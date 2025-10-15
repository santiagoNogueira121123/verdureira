import 'package:verdureira/src/models/item_modelo.dart';

ItemModelo maca = ItemModelo(
  nomeItem: "Maçã",
  imagemUrl: "assets/frutas/apple.png",
  preco: 5.5,
  unidadeMedida: "KG",
  descricao: "Maçã doce e vermelhinha.",
);

ItemModelo uva = ItemModelo(
  nomeItem: "Uva",
  imagemUrl: "assets/frutas/grape.png",
  preco: 8.0,
  unidadeMedida: "KG",
  descricao: "Uvas doces e roxinhas.",
);

ItemModelo pera = ItemModelo(
  nomeItem: "Pera",
  imagemUrl: "assets/frutas/pear.png", // troque se for outro arquivo
  preco: 10.0,
  unidadeMedida: "KG",
  descricao: "Peras fresquinhas e maduras.",
);

ItemModelo kiwi = ItemModelo(
  nomeItem: "Kiwi",
  imagemUrl: "assets/frutas/kiwi.png",
  preco: 6.5,
  unidadeMedida: "KG",
  descricao: "Kiwis docinhos e saborosos.",
);

ItemModelo manga = ItemModelo(
  nomeItem: "Manga",
  imagemUrl: "assets/frutas/mango.png",
  preco: 7.0,
  unidadeMedida: "KG",
  descricao: "Mangas suculentas e cheias de sabor.",
);

ItemModelo mamao = ItemModelo(
  nomeItem: "Mamão",
  imagemUrl: "assets/frutas/papaya.png",
  preco: 6.0,
  unidadeMedida: "KG",
  descricao: "Mamões doces e frescos, prontos para consumo.",
);

List<ItemModelo> itens = [
  maca,
  uva,
  pera,
  kiwi,
  manga,
  mamao,
];

 List<String> categorias = [
    'Frutas',
    'Grãos',
    'Verduras',
    'Temperos',
    'Cereais',
  ];
