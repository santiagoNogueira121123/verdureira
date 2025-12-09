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

ItemModelo caju = ItemModelo(
  nomeItem: "caju",
  imagemUrl: "assets/frutas/caju.png",
  preco: 6.0,
  unidadeMedida: "KG",
  descricao:
      "O melhor caju da região e que conta com o melhor preço de qualquer quitanda. Este item conta com vitaminas essenciais para o fortalecimento corporal, resultando em uma vida saudável.",
);

List<ItemModelo> itens = [maca, uva, goiaba, kiwi, manga, caju];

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
    idPedido: "20251203",
    status: "pagamento_pendente",
    criarDataHora: DateTime.parse('2025-12-12 16:00:00.00'),
    dataVencimento: DateTime.parse('2025-12-13 18:00:00.0'),
    itens: [ItenscarrinhoModel(itemModelo: maca, quantidade:2), ItenscarrinhoModel(itemModelo: manga, quantidade: 2)],
    copiaCola: "abc12345",
  ),
  PedidoModelo(
    idPedido: "20251205",
    status: "enviado",
    criarDataHora: DateTime.parse('2025-12-20 15:00:00.00'),
    dataVencimento: DateTime.parse('2025-12-22 17:00:00.00'),
    itens: [ItenscarrinhoModel(itemModelo: uva, quantidade:2), ItenscarrinhoModel(itemModelo: kiwi, quantidade: 3)],
    copiaCola: "abc12345",
  ),
   PedidoModelo(
    idPedido: "20250712",
    status: "estonado",
    criarDataHora: DateTime.parse('2025-12-18 12:00:00.00'),
    dataVencimento: DateTime.parse('2025-12-18 14:00:00.00'),
    itens: [ItenscarrinhoModel(itemModelo: caju, quantidade:2), ItenscarrinhoModel(itemModelo: goiaba, quantidade: 3)],
    copiaCola: "abc12345",
  ),
];
