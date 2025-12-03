import 'package:verdureira/src/models/ItensCarrinhoModel.dart';

class PedidoModelo {
  String idPedido;
  String status;
  DateTime criarDataHora;
  DateTime dataVencimento;
  List<ItenscarrinhoModel> itens;
  String copiaCola;
  double totalPedido;

  PedidoModelo({
    required this.idPedido,
    required this.status,
    required this.criarDataHora,
    required this.dataVencimento,
    required this.itens,
    required this.copiaCola,
    required this.totalPedido,
  });
}
