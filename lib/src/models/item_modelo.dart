import 'dart:core';

class ItemModelo {
  String nomeItem;
  String imagemUrl;
  double preco;
  String unidadeMedida;
  String descricao;

  ItemModelo({
    required this.nomeItem,
    required this.imagemUrl,
    required this.preco,
    required this.unidadeMedida,
    required this.descricao,
  });
}
