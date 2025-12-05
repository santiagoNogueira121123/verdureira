import 'package:verdureira/src/models/ItensCarrinhoModel.dart';
import 'package:verdureira/src/models/PedidoModelo.dart';
import 'package:verdureira/src/models/item_modelo.dart';
import 'package:verdureira/src/models/UsuarioModelo.dart';

ItemModelo maca = ItemModelo(
  nomeItem: "Maçã",
  imagemUrl: "assets/frutas/apple.png",
  preco: 5.5,
  unidadeMedida: "KG",
  descricao:
      "A melhor maçã da região e que conta com o melhor preço de qualquer quitanda. Este item conta com vitaminas essenciais para o fortalecimento corporal, resultando em uma vida saudável.",
);

ItemModelo uva = ItemModelo(
  nomeItem: "Uva",
  imagemUrl: "assets/frutas/grape.png",
  preco: 8.0,
  unidadeMedida: "KG",
  descricao:
      "A melhor uva da região e que conta com o melhor preço de qualquer quitanda. Este item conta com vitaminas essenciais para o fortalecimento corporal, resultando em uma vida saudável.",
);

ItemModelo goiaba = ItemModelo(
  nomeItem: "Goiaba",
  imagemUrl: "assets/frutas/guava.png",
  preco: 10.0,
  unidadeMedida: "KG",
  descricao:
      "A melhor goiaba da região e que conta com o melhor preço de qualquer quitanda. Este item conta com vitaminas essenciais para o fortalecimento corporal, resultando em uma vida saudável.",
);

ItemModelo kiwi = ItemModelo(
  nomeItem: "Kiwi",
  imagemUrl: "assets/frutas/kiwi.png",
  preco: 6.5,
  unidadeMedida: "KG",
  descricao:
      "O melhor kiwi da região e que conta com o melhor preço de qualquer quitanda. Este item conta com vitaminas essenciais para o fortalecimento corporal, resultando em uma vida saudável.",
);

ItemModelo manga = ItemModelo(
  nomeItem: "Manga",
  imagemUrl: "assets/frutas/mango.png",
  preco: 7.0,
  unidadeMedida: "KG",
  descricao:
      "A melhor manga da região e que conta com o melhor preço de qualquer quitanda. Este item conta com vitaminas essenciais para o fortalecimento corporal, resultando em uma vida saudável.",
);

ItemModelo mamao = ItemModelo(
  nomeItem: "Mamão",
  imagemUrl: "assets/frutas/papaya.png",
  preco: 6.0,
  unidadeMedida: "KG",
  descricao:
      "O melhor mamão da região e que conta com o melhor preço de qualquer quitanda. Este item conta com vitaminas essenciais para o fortalecimento corporal, resultando em uma vida saudável.",
);

List<ItemModelo> itens = [maca, uva, goiaba, kiwi, manga, mamao];

List<String> categorias = [
  'Frutas',
  'Grãos',
  'Verduras',
  'Temperos',
  'Cereais',
];

List<ItenscarrinhoModel> itensCarrinho = [
  ItenscarrinhoModel(itemModelo: maca, quantidade: 1),
  ItenscarrinhoModel(itemModelo: manga, quantidade: 2),
  ItenscarrinhoModel(itemModelo: uva, quantidade: 3),
];

Usuariomodelo usuariomodelo = Usuariomodelo(
  nome: 'teste',
  email: 'teste@gmail.com',
  cpf: '999.999.999-99',
  telefone: '(99)99999-9999',
  senha: 'senha',
);

List<PedidoModelo> pedidos = [
  PedidoModelo(
    idPedido: "12345",
    status: "pagamento_pendente",
    criarDataHora: DateTime.parse('2021-06-25 16:00:00.00'),
    dataVencimento: DateTime.parse('2021-06-18 16:00:58.470'),
    itens: [ItenscarrinhoModel(itemModelo: maca, quantidade:2), ItenscarrinhoModel(itemModelo: manga, quantidade: 2)],

    copiaCola: "abc12345",
    totalPedido: 25,
  ),
  PedidoModelo(
    idPedido: "67890100",
    status: "enviado",
    criarDataHora: DateTime.parse('2022-06-18 15:00:58.470'),
    dataVencimento: DateTime.parse('2022-06-20 16:00:58.470'),
    itens: [ItenscarrinhoModel(itemModelo: maca, quantidade:2), ItenscarrinhoModel(itemModelo: manga, quantidade: 2)],

    copiaCola: "abc12345",
    totalPedido: 25,
  ),
  
];
