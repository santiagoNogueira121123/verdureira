import 'package:verdureira/src/models/Item_modelo.dart';

class ItenscarrinhoModel {
  ItemModelo itemModelo;
  int quantidade;

  ItenscarrinhoModel({required this.itemModelo, required this.quantidade});

  precoTotal() => itemModelo.preco * quantidade;
  
}
