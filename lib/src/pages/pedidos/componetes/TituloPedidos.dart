import 'dart:math';

import 'package:flutter/material.dart';
import 'package:verdureira/src/config/CoresCustomizadas.dart';
import 'package:verdureira/src/config/dataApp.dart';
import 'package:verdureira/src/models/ItensCarrinhoModel.dart';
import 'package:verdureira/src/models/PedidoModelo.dart';
import 'package:verdureira/src/pages/pedidos/componetes/StatusPedidosWidget.dart';
import 'package:verdureira/src/pages/widgtes_comuns/janelaPagamento.dart';
import 'package:verdureira/src/services/ServicosUteis.dart';

class TituloPedidos extends StatelessWidget {
  final PedidoModelo pedidos;
  TituloPedidos({super.key, required this.pedidos});

  final Servicosuteis servicosUteis = Servicosuteis();
  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("pedido: ${pedidos.idPedido}"),
              Text(
                servicosUteis.formatarDataHora(pedidos.criarDataHora),
                style: const TextStyle(fontSize: 12, color: Colors.black),
              ),
            ],
          ),
          childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          expandedCrossAxisAlignment: CrossAxisAlignment.stretch, 
          children: [
            IntrinsicHeight(
              child: Row(
                children: [
                  //lista de produtos
                  Expanded(
                    flex: 4,
                    child: SizedBox(
                      height: 150,
                      child: ListView(
                        // Adicionar shrinkWrap: true é bom se este ListView não tiver rolagem
                        children: pedidos.itens.map((item) {
                          return _tituloPedidoWidget(
                            servicosUteis: servicosUteis,
                            ItemPedido: item,
                          );
                        }).toList(),
                      ),
                    ),
                  ),

                  //divisao
                  VerticalDivider(
                    color: Colors.grey.shade300,
                    thickness: 2,
                    width: 8,
                  ),

                  //status do pedido
                  Expanded(
                    flex: 2,
                    child: StatusPedidosWidget(
                      status: pedidos.status,
                      expirado: pedidos.dataVencimento.isBefore(DateTime.now()),
                    ),
                  ),
                ],
              ),
            ),


            const SizedBox(height: 10),

            // Total (Alinhado à Esquerda)
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text.rich(
                  TextSpan(
                    style: const TextStyle(fontSize: 20),
                    children: [
                      const TextSpan(
                        text: "Total: ",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      TextSpan(
                        text: servicosUteis.precoParamoeda(pedidos.totalPedido),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            Visibility(
              visible: pedidos.status == "pagamento_pendente", 
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 40), 
                  backgroundColor: Corescustomizadas.corCustomizadaComplementar,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (_) {
                      return Janelapagamento(pedido: pedidos,);
                    },
                  );
                },
                icon: const Icon(Icons.pix),
                label: const Text('Ver QR Code Pix'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _tituloPedidoWidget extends StatelessWidget {
  const _tituloPedidoWidget({
    super.key,
    required this.servicosUteis,
    required this.ItemPedido,
  });

  final Servicosuteis servicosUteis;

  final ItenscarrinhoModel ItemPedido;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Quantidade e Unidade
          Text(
            '${ItemPedido.quantidade} ${ItemPedido.itemModelo.unidadeMedida}',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),

          const SizedBox(width: 8),

          // Nome do Item
          Expanded(child: Text(ItemPedido.itemModelo.nomeItem, maxLines: 2)),

          const SizedBox(width: 8),

          // Preço Total
          Text(servicosUteis.precoParamoeda(ItemPedido.precoTotal())),
        ],
      ),
    );
  }
}