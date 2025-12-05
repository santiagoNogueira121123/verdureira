import 'dart:math';

import 'package:flutter/material.dart';
import 'package:verdureira/src/models/ItensCarrinhoModel.dart';
import 'package:verdureira/src/models/PedidoModelo.dart';
import 'package:verdureira/src/pages/pedidos/componetes/StatusPedidosWidget.dart';
import 'package:verdureira/src/services/ServicosUteis.dart';

class TituloPedidos extends StatelessWidget {
  final PedidoModelo pedidos;
  TituloPedidos({super.key, required this.pedidos});

  final Servicosuteis servicosUteis = Servicosuteis();
  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(20),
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
                style: TextStyle(fontSize: 12, color: Colors.black),
              ),
            ],
          ),
          childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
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
          
          const SizedBox(height: 10,),

          
          
     //total - Alinhado à Esquerda usando Row + MainAxisAlignment.start
            Row(
              mainAxisAlignment: MainAxisAlignment.start, // Alinha à esquerda
              children: [
                Text.rich(
                  TextSpan(
                    style: const TextStyle(
                      fontSize: 20,
                    ),
                      children:[
                    const    TextSpan(text: "Total: ", style:   TextStyle(
                          fontWeight: FontWeight.bold,
                        )
                        ),
                      TextSpan(text: servicosUteis.precoParamoeda(pedidos.totalPedido) )
                      ]
                  ),
                ),
              ],
            ),
          

    Visibility(
      visible: pedidos.status == "pagamento_pendente'",
      child: ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
        ),
        onPressed: () {},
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
        // Adicione crossAxisAlignment.start para alinhar o topo se houver quebra de linha
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Quantidade e Unidade (Compacto e Negrito)
          Text(
            '${ItemPedido.quantidade} ${ItemPedido.itemModelo.unidadeMedida}',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),

          const SizedBox(width: 8),

          // 2. Nome do Item (Expanded para usar o espaço central e quebrar a linha)
          Expanded(
            child: Text(
              // Adicione um espaço entre a unidade e o nome, mas não dentro do Texto
              ItemPedido.itemModelo.nomeItem,
              // Tenta exibir o texto em uma linha, se não der, quebra a palavra
              maxLines: 2, // Permite no máximo 2 linhas
              // overflow: TextOverflow.visible é padrão, mas é bom garantir
            ),
          ),

          const SizedBox(width: 8),

          // 3. Preço Total (Fixo na direita)
          Text(servicosUteis.precoParamoeda(ItemPedido.precoTotal())),
        ],
      ),
    );
  }
}
